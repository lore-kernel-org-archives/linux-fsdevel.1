Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535884;
	b=EuiGPAapIwNtAu6EJ1VhMHQpIr06zWLbKqBDZw1cI5ZSzTPBDNXxSKa5Ywg/8IBgwpXs
	 wVEN2F5NLVCpQUJmCVZre6LeZxI613WoAF4Lk7ih1Webwsw/agysopnbI+tmYOi81zQKT
	 wRK0rTpfiDU4Eg6Dkb3do6gCuQlYYZH4e5tQP7oyvC+Nq0D00t9VswiEJd18f7YqC7Hd4
	 aWdc76OzJOP6HU3iwFG4puvBQJ/VuH76DfKCDeysh70DeUf90vx8eAYbx6YdusAghD1B2
	 wGbGUKThCiysP0ZS9u6YHD52kvcI89+RMVr2599WIkA4mmv7ix7N/echOUV8G2i/+2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535884;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=khIpSAVdFXhmzd22f7V9dY45bSBhjw/SGP20449z/KE=;
	b=A0ZthFu81r1Klptvw/qr63Xcq6pP+x+W/0Ki4iwfl/RWVscceHsLXGtbOPpY8ODzP/ac
	 8KkOCA/9qvgnfizjzJnjoApyXW7/7L4sXu0b+wAJaEpV7vNKAK00FgKUrIlSpyu2PJ6nW
	 GSWNfYolZieWkHpEfXNHTaio5U0ksHhb43eKMAlywBxsrGGU1Cj2RMskib/6SUttYDM+R
	 GP2MEtKPDblXsPVP/EEslFLvQGE/a3L+dTNomcZKYGHUIPPwKFLkYTanY/Fc6dX7pOPmF
	 oZ79g/O1Z5U6Ti3rk6Dl7cwpNblxSAxS//3cZkGCqrnAqn2V/99kGMEWxGfEVYOvWtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BH3JPhbL;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79805606A31F;
	Tue, 29 Dec 2026 09:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79805606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BH3JPhbL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798535885; x=1830071885;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=khIpSAVdFXhmzd22f7V9dY45bSBhjw/SGP20449z/KE=;
  b=BH3JPhbL3QP9/5KpOz9JwEgp6CEG+I60W0bSz2Etqos1zU2tvEYDNuPS
   ge7BlqbaTnM/Xe/VgtamVYS46kfSsHUbJypsTqXy3BDKFYJvrzbqla0hd
   TIt/2JQpJgeVc5/yyqJcSWNR2h1pjoD1VZBZSFJi5EkvnAEtTVpB04q9k
   tvtcOntXDnR6xps+ViQ1bVlCuZ6HB+sHyU1Qhh4NWSl8ggDaMylumQfLe
   UqJaBT2DJAbOtEEPUAIMq6OjF7GM1D7tCaIzLXEq1mVULIvlVAcCX0XcA
   SCiFTjA0996MYVyWQbPcftKCurm0GR9ASVXeceeROAUBk08Z2SVmRzACt
   Q==;
X-CSE-ConnectionGUID: IxtfrsbFQ5G2CIhoArJn0A==
X-CSE-MsgGUID: d5mZgvQJSOGZ5kA0PGllFA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7504120"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7504120"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 01:18:04 -0800
X-CSE-ConnectionGUID: Wi/fNecYTOq80svpb/7d1A==
X-CSE-MsgGUID: K6gYi3VGRTOB5ykuRHNh5w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="12007833"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.230])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 01:18:02 -0800
Date: Tue, 29 Dec 2026 11:17:59 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Mohamed Lamine Karaoui <moharaka@gmail.com>
Cc: jack@suse.cz, brauner@kernel.org, W_Armin@gmx.de, HsuehBo@126.com,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] fs/nls: use the unprefixed byteorder helpers in
 the UTF-16 helpers
Message-ID: <azN6xxJ4WPUv80C7@ashevche-desk.local>
References: <20261224072435.2834522-1-moharaka@gmail.com>
 <20261224072435.2834522-2-moharaka@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224072435.2834522-2-moharaka@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 24, 2026 at 08:24:33AM +0100, Mohamed Lamine Karaoui wrote:
> put_utf16() and get_utf16() use the double-underscore variants
> __cpu_to_le16(), __cpu_to_be16(), __le16_to_cpu() and __be16_to_cpu().
> Those are the low-level names; in-kernel code normally uses
> cpu_to_le16(), cpu_to_be16(), le16_to_cpu() and be16_to_cpu().
> 
> Switch to the unprefixed forms. No functional change.

Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

-- 
With Best Regards,
Andy Shevchenko


