Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912880;
	b=ZR4IlywDeqwDZ0+Vd8V1EbXm7B9K6+l1Njr52bzdl4FGMVrxVYLR2Ym/6I7Y/NnAv7nf
	 r7kfgQOKGPDBBJW0IbBRFAiTirOvw+1ebzoxs+sV1Ua0cUKhON01fYhavZuwI55AQ5U+y
	 ZxPuCDKTm7d5aFW7g++rz7ds/7uCUXSk8pmwnwscolGH5hdMVX4bKsfeSp3B32tGCVeUY
	 t+ZDzm7PZ3verIeX1sxKkoSlSaFfuIRXkaYC+AquelpG2FvEfyNtOxP+X/aDDmnV4wruN
	 wZK8SQVAmgzOkEudJS+/aJQiZjyPHVs7JDov69LuenUIZObTZhUfsIgalUrsFlk/7Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912880;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=z3cA3JWSWSuMYAGL+M5nZbPJOqSM3KHXOMRNZuqnWpM=;
	b=L56Owv9AGy+xkv4sPLEIEEZ4Sborww2SxjvryxkO1R8Ph36eVHJlC0YTH9fvMlgknaA9
	 zaBbJseyXovLZ2FSfvcaOXIW6ctTYQwtknLWCbQEAuvM0hHguUg/A+ZwPYGa2hs7VMQ0j
	 6MGjK8/kivA3oOCH0ZHp4/s2WlGs3p9aHYVrVcx3aU69oaM4WeWB+ZlMtQ/J6IO0NE9+U
	 U5YQX7eMNKrJxYyM79n8SlGpBIeLpSkVXwKJZCh5qKxlf99PTg6/ihtyMhA6Nyl0xf4bW
	 a/SLR60BXYzVXd3RsUafWlenvASHgs+uRei/1pE5DnjW/D2/iZ36XuQ6rU/2VmVWlDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SQaUzzeJ;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B4F0606A31D;
	Thu, 10 Dec 2026 14:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B4F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SQaUzzeJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796912880; x=1828448880;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=z3cA3JWSWSuMYAGL+M5nZbPJOqSM3KHXOMRNZuqnWpM=;
  b=SQaUzzeJMKMGkOIXi1i4WO87rV0hMdKf5tP+43e/NEpsg24TvmfUzTap
   cyznXrO9dCsBm171MOXUsnZl1gpmif8vnYl55r7O97YhOj/101sxLIbDC
   YcoPbr2uwKNqezVLmQE4Fn7PGuM2jD5fY6FRgQvmUP3gF6YzTUfU5ClRN
   DcaDTQYq709P6t7MFg1kQsT0J4XAeMBXaksJpX4wjfB/uZB5bBdDCda7v
   MhHsrQ99yGpZa/rxy8a/WSE9Vd5sb13hAY2t2VospE13NBp8Q3jM+9jE4
   R4KZzbLYEE0/IIdOzoDdPbGD+LFZ6TZSVzAlpwaJF/43x2cNnJV0dHdB4
   A==;
X-CSE-ConnectionGUID: Oibc3OJtQGej7TdSE4d6sw==
X-CSE-MsgGUID: Ym89wQg1QF6nGzzHEXN/rA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6021671"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="6021671"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:27:46 -0800
X-CSE-ConnectionGUID: noGvHtt2QYC5SMD9gsG89g==
X-CSE-MsgGUID: IejK893TQi6QKofg5tTYPw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15553496"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:27:42 -0800
Date: Thu, 10 Dec 2026 16:27:40 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Chris Down <chris@chrisdown.name>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	Petr Mladek <pmladek@suse.com>,
	John Ogness <john.ogness@linutronix.de>, printk@lists.linux.dev,
	kernel-team@meta.com
Subject: Re: [PATCH] docs: filesystems: proc: Document the nbcon flag in
 /proc/consoles
Message-ID: <axq23AxeeYscXREW@ashevche-desk.local>
References: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>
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
In-Reply-To: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 09, 2026 at 04:26:48PM -0500, Chris Down wrote:
> Since commit c83a20662dd0 ("proc: Add nbcon support for
> /proc/consoles"), /proc/consoles shows an N among the flags of an nbcon
> console, but the table in proc.rst was never updated. Let's do so.

...

>    > cat /proc/consoles
> -  tty0                 -WU (ECp)       4:7
> -  ttyS0                -W- (Ep)        4:64
> +  ttyS0                -W- (EC N  a)    4:64
> +  tty0                 -WU (E   p  )    4:1

Does this excerpt hold the syntax (exact tab and/or spaces, et cetera)?

-- 
With Best Regards,
Andy Shevchenko


