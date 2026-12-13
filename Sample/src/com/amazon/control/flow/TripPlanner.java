package com.amazon.control.flow;

public class TripPlanner {
	public String tripPlan(String src, String dest, int budget) {
		String suggestion = null;
		if (budget <= 1000) {
			suggestion = "You can be home only!!";
			System.out.println(suggestion);
		} else if (budget > 1000 && budget <= 3000) {
			suggestion = "You can visit city only like lalbag ... or you can watch movie neaby...";
			System.out.println(suggestion);
		} else if (budget > 3000 && budget <= 5000) {
			suggestion = "you can hire texi and visit near by place like myshore...";
			System.out.println(suggestion);
		}else {
			suggestion="you can visit goa..";
			System.out.println(suggestion);
		}
		return suggestion;
	}

}
