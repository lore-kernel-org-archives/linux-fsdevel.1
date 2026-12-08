Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746738;
	b=0iYTIn3Ensr7ZD0mp+g0uU221SS3W5AV5F3UBkx6KuNkF6KBvUtRmnfbsymmz0NOd79Y
	 QGmUjRKRbanXFnyIyMV3+yvoRPrFDxMrkxIK9ThBR35SOewJP2ofYUYPdlipJDM4BYp0Q
	 lJwzLE9n+/UM3GEpBCpPZl5RpRpwB1m4m7ZPc6HCcpfzHjBATSO6XEIPZwb59cpYIApvU
	 rxpKmTSZ47X52Na5DrxUzpSdzv3Cf/RcVSYUblgm+PMWjF9GDep0F/IS9JOI+e1xeBySg
	 qMDtWIJs6qauCzSO3vi4uNUOcJTWnDuE7HSfAbSmmk3YNXZvY5UqhtKweIMqIkJEq6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746738;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=wVvIIQzYQd6SzGpkUfxbYczsgFb0TLSnNydGnQfyZXk=;
	b=PYFgHi3/lLLtHlUrgmCADWzbBWgNfg/KgmMLJarfkaWRguRkVJ7sR5jaaWXXVzUHRwZl
	 ca5DAT6nYc8YOblQFGKj0Bn4KlIAEuxLfsGCGkfoHU/V7zxQm1j+4wdfyt43l/V6a86rG
	 0qAinYmrNZl2D04f5bxGSzIxbOGqoPguwZlA/lUWPqZWWaT1+iSnS/6RpgY8uVD1JBJcU
	 AXRal+Hs5q7ZO0/HDXx6Gkgf00zklCe28xskXp51n3qdl4/3z5J47+0mwuIBW9zatw2D9
	 2azdw4URKsJWxLbiT5Y/DSm4IPVl93IFdcNVku2u6tQdQEXiIQpvwwgFQrgfc4zZCVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IMqI7EBI;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23D05606A330;
	Tue,  8 Dec 2026 16:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23D05606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IMqI7EBI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796746738; x=1828282738;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=wVvIIQzYQd6SzGpkUfxbYczsgFb0TLSnNydGnQfyZXk=;
  b=IMqI7EBIOwuLpbIdFQNvP3Yt1xVRgxTG4WT4OmWTen4l6/4DLuqDz+Uc
   ZvgSMJe3SK2AYJOxzwwGHO/G1BMx9OQCFtSkXmRNvtxQq89RYDIK6MIsz
   0l3lOIo4yHefCbB/3ohlD/MVBkMZD/K2s8MfclslpK0459EkOfPhTJZWW
   76ww+2gi2ZLaGmtJ6TjfZJzJBIwVBddlaY6wqQRsoRY1JfxXZcFE46T2h
   tqERdxfm+MGwrme7tN+DZcvPXTyyfmGNnVTH6ixTKJ6lbVxY1HezLwypa
   BfUs61zkBLFMroNNKvb9q5ls9aPwD1cLLxKu8aJmL4MWJezyl68hPdDZk
   g==;
X-CSE-ConnectionGUID: p4CK3QD5QIqJCiMYYH3GMA==
X-CSE-MsgGUID: immAJlPCRhuLZt3uiStVSA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5610073"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5610073"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 08:18:57 -0800
X-CSE-ConnectionGUID: 0jmGptW7Qq2/BPwZMsxkSQ==
X-CSE-MsgGUID: uodQW+GVRl+ojQnax/6W5A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14914160"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.199])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 08:18:55 -0800
Date: Tue, 8 Dec 2026 18:18:53 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Chris Down <chris@chrisdown.name>
Cc: pmladek@suse.com, john.ogness@linutronix.de, rostedt@goodmis.org,
	senozhatsky@chromium.org, printk@lists.linux.dev, leitao@debian.org,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] proc: consoles: Stop repeating the last console when the
 list changes between reads
Message-ID: <axgt7TJnJyaQZnia@ashevche-desk.local>
References: <1767f6688c8d5283537b4f6e92689b2116b0f139.1796708058.git.chris@chrisdown.name>
 <axe8fqVW2WhYbG2V@ashevche-desk.local>
 <axgodAGroPsmHVpK@chrisdown.name>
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
In-Reply-To: <axgodAGroPsmHVpK@chrisdown.name>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 08, 2026 at 10:55:32AM -0500, Chris Down wrote:
> Andy Shevchenko writes:
> >This might be problematic when the list goes over 1 page. In such a case show
> >simply may not give all the data. Also, if there are sleeping functions the
> >output can take ages and produce stalls. I believe you need synchronisation
> >of seq ops with other netconsole and/or console code.
> 
> I think that might be a bit outdated, perhaps? seq_read_iter() takes care
> of that.
> 
> I also manually tested with 152 consoles which gives 5328 bytes, and
> reading one byte at a time still gaves the right results.
> 
> But let me know if I missed something.

I refer to this case 00ee22c28915 ("PM / wakeup: Use seq_open() to show wakeup
stats"). Yes, I see that here we use procfs and it has some differences, but
the question still stands: Are we sure the same condition may not happen here?

-- 
With Best Regards,
Andy Shevchenko


