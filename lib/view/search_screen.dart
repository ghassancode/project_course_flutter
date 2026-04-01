import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_decore_app/core/theme_app.dart';
import 'package:home_decore_app/model/furniture_model.dart';
import 'package:home_decore_app/providers/furniture_provider.dart';
import 'package:home_decore_app/view/furniture_details_screen.dart';
import 'package:home_decore_app/view/home_page/home_component.dart';
import 'package:provider/provider.dart';

class SearchScreen extends StatefulWidget {
  SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";
  List<FurnitureModel> _filteredFurniture = [];

  @override
  void initState() {
    super.initState();
    final furnitureProvider = Provider.of<FurnitureProvider>(context, listen: false);
    _filteredFurniture = furnitureProvider.allFurniture;
  }

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
      _updateFilters();
    });
  }

  void _updateFilters() {
    final furnitureProvider = Provider.of<FurnitureProvider>(context, listen: false);
    setState(() {
      _filteredFurniture = furnitureProvider.allFurniture.where((item) {
        final matchesQuery = item.name.toLowerCase().contains(_searchQuery.toLowerCase());
        return matchesQuery;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: ThemeApp.brownColorApp),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Search',
          style: TextStyle(
            color: ThemeApp.pinkColorApp,
            fontSize: 25.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 10.h),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 15.w),
                    decoration: BoxDecoration(
                      color: Color(0xFFFBECE8),
                      borderRadius: BorderRadius.circular(15.r),
                    ),
                    child: TextField(
                      controller: _searchController,
                      onChanged: _onSearchChanged,
                      decoration: InputDecoration(
                        hintText: "Search furniture...",
                        border: InputBorder.none,
                        hintStyle: TextStyle(color: Colors.grey),
                        icon: Icon(Icons.search, color: ThemeApp.pinkColorApp),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                GestureDetector(
                  onTap: () => _showFilterBottomSheet(context),
                  child: Container(
                    padding: EdgeInsets.all(12.w),
                    decoration: BoxDecoration(
                      color: ThemeApp.pinkColorApp,
                      borderRadius: BorderRadius.circular(15.r),
                    ),
                    child: Icon(Icons.tune, color: Colors.white, size: 24.sp),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: _filteredFurniture.isEmpty
                ? _buildEmptyState()
                : GridView.builder(
                    padding: EdgeInsets.all(22.w),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.7,
                      crossAxisSpacing: 15.w,
                      mainAxisSpacing: 15.h,
                    ),
                    itemCount: _filteredFurniture.length,
                    itemBuilder: (context, index) {
                      final item = _filteredFurniture[index];
                      return ProductCard(
                        furniture: item,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => FurnitureDetailsScreen(furniture: item),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, size: 80.sp, color: Colors.grey[200]),
          SizedBox(height: 20.h),
          Text(
            "No results found",
            style: TextStyle(fontSize: 18.sp, color: Colors.grey, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  void _showFilterBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => FilterBottomSheet(
        onApply: (minPrice, maxPrice, category) {
          final furnitureProvider = Provider.of<FurnitureProvider>(context, listen: false);
          setState(() {
            _filteredFurniture = furnitureProvider.allFurniture.where((item) {
              final matchesQuery = item.name.toLowerCase().contains(_searchQuery.toLowerCase());
              final matchesPrice = item.price >= minPrice && item.price <= maxPrice;
              final matchesCategory = category == "All" || item.category == category;
              return matchesQuery && matchesPrice && matchesCategory;
            }).toList();
          });
        },
      ),
    );
  }
}

class FilterBottomSheet extends StatefulWidget {
  final Function(double, double, String) onApply;
  FilterBottomSheet({super.key, required this.onApply});

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  RangeValues _priceRange = RangeValues(100, 1500);
  String _selectedCategory = "All";
  final List<String> _categories = ["All", "Bedroom", "Livingroom", "Kitchen", "Dining Room", "Office"];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(30.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(40.r),
          topRight: Radius.circular(40.r),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 50.w,
              height: 5.h,
              decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(10.r)),
            ),
          ),
          SizedBox(height: 25.h),
          Text("Filter", style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold)),
          SizedBox(height: 25.h),
          Text("Price Range", style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
          RangeSlider(
            values: _priceRange,
            min: 0,
            max: 2000,
            activeColor: ThemeApp.pinkColorApp,
            inactiveColor: Color(0xFFFBECE8),
            onChanged: (values) {
              setState(() => _priceRange = values);
            },
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("\$${_priceRange.start.round()}"),
              Text("\$${_priceRange.end.round()}"),
            ],
          ),
          SizedBox(height: 25.h),
          Text("Categories", style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
          SizedBox(height: 12.h),
          Wrap(
            spacing: 10.w,
            runSpacing: 10.h,
            children: _categories.map((cat) {
              final isSelected = _selectedCategory == cat;
              return GestureDetector(
                onTap: () => setState(() => _selectedCategory = cat),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h),
                  decoration: BoxDecoration(
                    color: isSelected ? ThemeApp.pinkColorApp : Color(0xFFFBECE8),
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                  child: Text(
                    cat,
                    style: TextStyle(color: isSelected ? Colors.white : ThemeApp.pinkColorApp),
                  ),
                ),
              );
            }).toList(),
          ),
          SizedBox(height: 40.h),
          SizedBox(
            width: double.infinity,
            height: 55.h,
            child: ElevatedButton(
              onPressed: () {
                widget.onApply(_priceRange.start, _priceRange.end, _selectedCategory);
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: ThemeApp.pinkColorApp,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30.r)),
                elevation: 0,
              ),
              child: Text("Apply", style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold)),
            ),
          ),
          SizedBox(height: 20.h),
        ],
      ),
    );
  }
}
