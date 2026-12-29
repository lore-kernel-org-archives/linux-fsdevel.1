Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536109;
	b=tlkGF0nFBcypP1zRxEgrPIuC8tW7rByHEPkkGeJwtvUSdq4/+IM2ooqLTpCCxeJUDYHA
	 uTfqcmBcrpRIcqiYSgXNUazqzIkchk7QvLo2Ll/PY4lPubhG9lWdAxTAFrc5vxtfbeANh
	 e+uJXIUk0lKx88YkTSILN3tgmB7v/G6kHKQCNoyZGo0XYl9Bq+4O14Wm7zQDq6NfrdNhZ
	 fgaQNe/PxFR9nYhOobeg8KVkVoilZLr9wd2VhilvG3TC64aCgA3oPow5kGGWtVnoyzu+n
	 NAJUphHGb7yZ8vBivmziyOWnQmg7sCBLiCFLnsOzvBOSFrBNXIjLWsnG5Tw4o/T9naQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536109;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=g9ly7va8nafMf1fMnY0Bi68JRIPhm/rJDtiWQ3wdIEM=;
	b=wZEGutymykbiOEBrnsEhez3pb+ISWm9uZMy8DpmA0vAuw9Yjaer49y4HenaP4nsjKx3v
	 YYtONfOtC08GCvRUvGrgfxyfg0VyWitDuNPKxv1G3DYoxjrd+ixeFIKm9RK4pswpJRnCX
	 seqm6oy67ytK4ElvQYPrlO2usy1yRay6VvbmgKgN8wTQ2dkNsGjokXsbxyhFXBOKCaJr1
	 uU2mjcM4auvl3QS7OD9U9Q+3kfcfu4BEa2itgx+YTnLXbzchithwvyMGDSTXNAEUPSXh0
	 Z+nxUVht81rbHMCNzqCUnVV7LeNbip3+vNhEudbDjdIkDwhlC2GPAdrsHDZ4eglKukQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H9aWewpq;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C7D606A31F;
	Tue, 29 Dec 2026 09:21:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14C7D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H9aWewpq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798536109; x=1830072109;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=g9ly7va8nafMf1fMnY0Bi68JRIPhm/rJDtiWQ3wdIEM=;
  b=H9aWewpqdiEN2VniXkkvcgsNgr7egMIfV6r0iNR76mAIYvOl0ZYApu3Z
   +Gi/kwkJYZiHGPM/G+8HtL79DO4RB+jpzrIWvf94bKlh8CKL/hOuij/oF
   MSBuVXUU5O4g0k6/yH4tiqxrC2l0pZIkojRZdZPOtNrsKTvJyeBcIsIKA
   tbg9Z3dFvi7vCvbOYXcr3CFYK944Vbh/H0gWAPO6WT0rUGUdbrfrpszXu
   QLN0LLh7rYhP+7y6QRWXlon7IrjzDfCJVYEhRpxfFsYPB4CLHgDSJhfLC
   KxFcTFrfLcm1d51BVtZhcqnH2wHNMitLZd7IVhnlLRjpV3lbcVM1vqHB/
   A==;
X-CSE-ConnectionGUID: 1UoNf0vuR7qtx7EUnXf2fg==
X-CSE-MsgGUID: 9cpMlHKDRDyQ8rd9Wlrtvg==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7399860"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7399860"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 01:21:49 -0800
X-CSE-ConnectionGUID: oUTDxb7MR+SVl4zUimFK8g==
X-CSE-MsgGUID: OkEyVn/lQsW4QiMj8K7Uww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20312145"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.230])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 01:21:47 -0800
Date: Tue, 29 Dec 2026 11:21:44 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Mohamed Lamine Karaoui <moharaka@gmail.com>
Cc: jack@suse.cz, brauner@kernel.org, W_Armin@gmx.de, HsuehBo@126.com,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] fs/nls: annotate endianness conversions in the
 UTF-16 helpers
Message-ID: <azN7qHXtzRY1-pow@ashevche-desk.local>
References: <20261224072435.2834522-1-moharaka@gmail.com>
 <20261224072435.2834522-3-moharaka@gmail.com>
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
In-Reply-To: <20261224072435.2834522-3-moharaka@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 24, 2026 at 08:24:34AM +0100, Mohamed Lamine Karaoui wrote:
> put_utf16() and get_utf16() convert between CPU-endian values and
> wchar_t units holding little- or big-endian UTF-16 data. wchar_t and
> the unsigned argument are plain integer types, so sparse reports:
> 
>   fs/nls/nls_base.c:127:20: warning: incorrect type in assignment (different base types)
>   fs/nls/nls_base.c:130:20: warning: incorrect type in assignment (different base types)
>   fs/nls/nls_base.c:183:24: warning: cast to restricted __le16
>   fs/nls/nls_base.c:185:24: warning: cast to restricted __be16
> 
> Add __force casts to document that the wire-endian value is
> intentionally stored in, or read from, a wchar_t. No functional
> change.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

-- 
With Best Regards,
Andy Shevchenko


