(function ($) {
	"use strict";

/*===========================================
	=            Windows Load          =
=============================================*/
$(window).on('load', function () {
    preloader();
    wowAnimation();
    aosAnimation();
});


/*===========================================
	=            Preloader          =
=============================================*/
function preloader() {
	$('#preloader').delay(0).fadeOut();
}
$(document).ready(function () {
	setTimeout(preloader, 800);
});


/*===========================================
	=    		Mobile Menu			      =
=============================================*/
if ($('.tgmenu__wrap li.menu-item-has-children ul, .tgmenu__wrap li.menu-item-has-children .tg-mega-menu-wrap').length) {
	$('.tgmenu__wrap .navigation li.menu-item-has-children').each(function () {
		if (!$(this).children('.dropdown-btn').length) {
			$(this).append('<div class="dropdown-btn"><span class="plus-line"></span></div>');
		}
	});
}

if ($('.tgmobile__menu').length) {
	var mobileMenuContent = $('.tgmenu__wrap .tgmenu__main-menu').html();
	if (mobileMenuContent) {
		$('.tgmobile__menu .tgmobile__menu-box .tgmobile__menu-outer').append(mobileMenuContent);
	}

	$('.tgmobile__menu').on('click', 'li.menu-item-has-children .dropdown-btn', function () {
		$(this).toggleClass('open');
		$(this).prev('ul, .tg-mega-menu-wrap').slideToggle(300);
	});

	$('.mobile-nav-toggler').on('click', function () {
		$('body').addClass('mobile-menu-visible');
	});

	$('.tgmobile__menu-backdrop, .tgmobile__menu .close-btn').on('click', function () {
		$('body').removeClass('mobile-menu-visible');
	});
}


/*===========================================
	=     Menu sticky & Scroll to top      =
=============================================*/
$(window).on('scroll', function () {
	var scroll = $(window).scrollTop();
	if (scroll < 245) {
		$("#sticky-header").removeClass("sticky-menu");
		$('.scroll-to-target').removeClass('open');
		$("#header-fixed-height").removeClass("active-height");
	} else {
		$("#sticky-header").addClass("sticky-menu");
		$('.scroll-to-target').addClass('open');
		$("#header-fixed-height").addClass("active-height");
	}
});


/*===========================================
	=           Scroll Up  	         =
=============================================*/
if ($('.scroll-to-target').length) {
	$(".scroll-to-target").on('click', function () {
		var target = $(this).attr('data-target');
		var $target = $(target);
		if ($target.length) {
			$('html, body').animate({
				scrollTop: $target.offset().top
			}, 300);
		}
	});
}


/*===========================================
	=          Data Background    =
=============================================*/
$("[data-background]").each(function () {
	$(this).css("background-image", "url(" + $(this).attr("data-background") + ")");
});

$("[data-bg-color]").each(function () {
	$(this).css("background-color", $(this).attr("data-bg-color"));
});


/*=============================================
	=            Header Top            =
=============================================*/
$(".tg-header__top-close").on("click", function () {
	$(".tg-header__top").toggleClass("active");
});


/*=============================================
	=        Swiper Sliders		      =
=============================================*/
if (typeof Swiper !== 'undefined') {
	if ($('.brand-active').length) {
		new Swiper('.brand-active', {
			slidesPerView: 5,
			spaceBetween: 24,
			loop: true,
			autoplay: {
				delay: 5000,
			},
			breakpoints: {
				'1500': { slidesPerView: 6 },
				'1200': { slidesPerView: 6 },
				'992': { slidesPerView: 5 },
				'768': { slidesPerView: 4 },
				'576': { slidesPerView: 3 },
				'0': { slidesPerView: 2 },
			},
		});
	}

	if ($('.hosting-active').length) {
		new Swiper('.hosting-active', {
			slidesPerView: 5,
			spaceBetween: 24,
			loop: true,
			breakpoints: {
				'1500': { slidesPerView: 5 },
				'1200': { slidesPerView: 5 },
				'992': { slidesPerView: 4 },
				'768': { slidesPerView: 3 },
				'576': { slidesPerView: 3 },
				'0': { slidesPerView: 2 },
			},
			navigation: {
				nextEl: ".hosting-button-next",
				prevEl: ".hosting-button-prev"
			},
		});
	}

	if ($('.testimonial-active-two').length) {
		new Swiper('.testimonial-active-two', {
			slidesPerView: 4,
			spaceBetween: 24,
			loop: true,
			breakpoints: {
				'1500': { slidesPerView: 4 },
				'1200': { slidesPerView: 4 },
				'992': { slidesPerView: 3 },
				'768': { slidesPerView: 3 },
				'576': { slidesPerView: 2 },
				'0': { slidesPerView: 1 },
			},
			navigation: {
				nextEl: ".testimonial-button-next",
				prevEl: ".testimonial-button-prev"
			},
		});
	}

	if ($('.tg-marquee-active').length) {
		var marqueeSwiper = new Swiper(".tg-marquee-active", {
			loop: true,
			freemode: true,
			slidesPerView: 'auto',
			spaceBetween: 0,
			centeredSlides: true,
			allowTouchMove: false,
			speed: 5000,
			autoplay: {
				delay: 1,
				disableOnInteraction: false,
			},
		});

		$('.tg-marquee-active').hover(function () {
			marqueeSwiper.autoplay.stop();
		}, function () {
			marqueeSwiper.autoplay.start();
		});
	}
}


/*=============================================
	=    		Testimonial Slick			      =
=============================================*/
if ($.fn.slick) {
	if ($('.testimonial-active').length) {
		$('.testimonial-active').slick({
			slidesToShow: 1,
			slidesToScroll: 1,
			arrows: true,
			prevArrow: '<button type="button" class="slick-prev"><i class="fas fa-arrow-left"></i></button>',
			nextArrow: '<button type="button" class="slick-next"><i class="fas fa-arrow-right"></i></button>',
			appendArrows: ".testimonial__nav",
			fade: true,
			dots: false,
			asNavFor: '.testimonial-nav'
		});
	}
	if ($('.testimonial-nav').length) {
		$('.testimonial-nav').slick({
			slidesToShow: 3,
			slidesToScroll: 1,
			asNavFor: '.testimonial-active',
			centerMode: true,
			focusOnSelect: true,
			dots: false,
			arrows: false,
		});
	}
}


/*===========================================
      =      Nice Select Js    =
=============================================*/
if ($.fn.niceSelect && $('.select').length) {
	$('.select').niceSelect();
}


/*=============================================
	=    		pricing Active  	       =
=============================================*/
$(".pricing-tab-switcher, .pricing-tab .tab-btn").on("click", function () {
	$(".pricing-tab-switcher, .pricing-tab .tab-btn").toggleClass("active");
	$(".pricing-tab").toggleClass("seleceted");
	$(".pricing__price").toggleClass("change-subs-duration");
});


/*=============================================
	=    		Intersection Observer 	       =
=============================================*/
if (!!window.IntersectionObserver) {
	var observer = new IntersectionObserver(function (entries, obs) {
		entries.forEach(function (entry) {
			if (entry.isIntersecting) {
				entry.target.classList.add("active-animation");
				obs.unobserve(entry.target);
			}
		});
	}, {
		rootMargin: "0px 0px -100px 0px"
	});
	document.querySelectorAll('.has-animation').forEach(function (block) {
		observer.observe(block);
	});
} else {
	document.querySelectorAll('.has-animation').forEach(function (block) {
		block.classList.remove('has-animation');
	});
}


/*=============================================
	=        Faq Active 	       =
=============================================*/
$(".accordion-header").on('click', function () {
	var $parentAccordion = $(this).closest('.accordion');
	$parentAccordion.find(".accordion-item").removeClass("active");
	$(this).parent().addClass("active");
});


/*=============================================
	=        Tooltip Active 	       =
=============================================*/
$(".tooltip-item").on('click', function () {
	$(".tooltip-item").removeClass("active");
	$(this).addClass("active");
});


/*=============================================
	=       Pricing More Features	       =
=============================================*/
$(".pricing__select").on('click', function () {
	$(this).closest('.pricing__box, .pricing__box-four').toggleClass("q4i-expanded");
	$(this).closest('.pricing__box-bottom').toggleClass("q4i-expanded");
});


/*=============================================
	=        Counter Up 	       =
=============================================*/
if ($.fn.counterUp && $(".counter-number").length) {
	$(".counter-number").counterUp({
		delay: 10,
		time: 1000,
	});
}


/*===========================================
	=         Marquee Active         =
=============================================*/
if ($.fn.marquee && $(".marquee_mode").length) {
	$('.marquee_mode').marquee({
		speed: 50,
		gap: 0,
		delayBeforeStart: 0,
		direction: 'left',
		duplicated: true,
		pauseOnHover: true,
		startVisible: true,
	});
}


/*=============================================
	=    		 Jarallax Active  	         =
=============================================*/
if ($.fn.jarallax && $('.jarallax').length) {
	$('.jarallax').jarallax({
		speed: 0.2,
	});
}


/*===========================================
	=        Magnific Popup    =
=============================================*/
if ($.fn.magnificPopup) {
	if ($('.popup-image').length) {
		$('.popup-image').magnificPopup({
			type: 'image',
			gallery: { enabled: true }
		});
	}
	if ($('.popup-video').length) {
		$('.popup-video').magnificPopup({
			type: 'iframe'
		});
	}
}


/*===========================================
      =       Odometer Active    =
=============================================*/
if ($.fn.appear && $('.odometer').length) {
	$('.odometer').appear(function () {
		var odo = $(".odometer");
		odo.each(function () {
			var countNumber = $(this).attr("data-count");
			$(this).html(countNumber);
		});
	});
}


/*===========================================
	=        Wow Active      =
=============================================*/
function wowAnimation() {
	if (typeof WOW !== 'undefined') {
		var wow = new WOW({
			boxClass: 'wow',
			animateClass: 'animated',
			offset: 0,
			mobile: false,
			live: true
		});
		wow.init();
	}
}


/*===========================================
	=           Aos Active       =
=============================================*/
function aosAnimation() {
	if (typeof AOS !== 'undefined') {
		AOS.init({
			duration: 1000,
			mirror: true,
			once: true,
			disable: 'mobile',
		});
	}
}

})(jQuery);
