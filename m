Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717701;
	b=X8JauhBI7GZBs44fJb/+Z+3TjZRLYwI7Pshs5zj201yJeuZNHLnLguDEXHFewkCTjVn8
	 AtHGIAGfz2NLFW7QHbIrf/WtL/IICK9ECb51mtj9ebDVqgchh5hfHNZxbqayGIB3iv3mZ
	 y2/nxsf/dTUoOJs8zaxvbWliqzNB63EXC7sjXsM342/3ATPFi5MBxvUe662eYYEsRTC/4
	 BizVfIW1Dnv6baWFcOTls8Mf/zwWQEdOn3ubZiLBZhyjnozhzwO5lxTfzQ4UMzvBun3jh
	 YVe+WnT+1xBgzttaVSABV6lotfeKeqWFad9M67DleoHK2rmkToQEzwvFWyF/YCOeApw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717701;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=bw/mQj0wnqixcAETnb7ZX43f8VZ+5qKH9cNGepgjwrI=;
	b=ioz++rL3f4oQ4++ELgG9wTri6x+dD7tkT5mGd/6pzCpbYCunsBy7KLOK1VmwGCR+OHXv
	 G3+O+Ib1RjlgdoSqJkGYLQJA8Zv7teH6lHDnWSZhJY7Ht9VbLOjasF+/WKBjFYldLLzoK
	 uaTDgtlMsnpY1gw0zs/p6ghN+DX7BwV+JnqIEdKDBe1UltNmDDG1nBpUzA0vIdaa8emWR
	 WnJx3yKCV62CkSLDEUTX1Ubkk4oR4hRnkddTY4yGdknNduXehK8ulA4OpHEunom3RXWli
	 wXYb+Vwulih2FQwiG3zvhUB8+0Vz163bIpgQY+Fui3jEHqD3E5Wb/9S7ppxzk3SSdwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="U/SLv98k";
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B66606A31D;
	Tue,  8 Dec 2026 08:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38B66606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U/SLv98k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796717702; x=1828253702;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=bw/mQj0wnqixcAETnb7ZX43f8VZ+5qKH9cNGepgjwrI=;
  b=U/SLv98keTjSMidhfkKroG5M8NWiJqni4IEDJSufJdH8vtWWeqc5UZUa
   3DsbEjiVuEJahYcooy3TzYByWz/TSEumzpTqpGR2EySOdcr0OzPxH/Xmq
   zDZDr61XXOn//exRKc+vYLGWetd2d11jOGXl33QmspZZwNqK7RCiDD7gZ
   QKq7KIXw0XJAfaR7towHSoraSgGBTtEb6J5N1MXp+ZA+4HYmXFLv1Dxla
   iOdPeKW83l1P4FmNKSbg+EwGZW+CQx6yiB1m2uuLtkzFWatekWxaeH3oR
   7eFPjnOqoyr6aFZsI9WEY4BUHyj9vZDQpJm2e9UzjFOVvS3BynEvOHffa
   g==;
X-CSE-ConnectionGUID: vjaFDJ2pQkuUYwKaHX60ew==
X-CSE-MsgGUID: PaYB+y2QQLWoeJneSQFldw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5655190"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5655190"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:14:59 -0800
X-CSE-ConnectionGUID: 15sAO1HLTNKm2gWKrRticQ==
X-CSE-MsgGUID: 3PAMC4L1TW2NzIpTrAmYMg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15172905"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.95])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:14:56 -0800
Date: Tue, 8 Dec 2026 10:14:54 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Chris Down <chris@chrisdown.name>
Cc: pmladek@suse.com, john.ogness@linutronix.de, rostedt@goodmis.org,
	senozhatsky@chromium.org, printk@lists.linux.dev, leitao@debian.org,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] proc: consoles: Stop repeating the last console when the
 list changes between reads
Message-ID: <axe8fqVW2WhYbG2V@ashevche-desk.local>
References: <1767f6688c8d5283537b4f6e92689b2116b0f139.1796708058.git.chris@chrisdown.name>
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
In-Reply-To: <1767f6688c8d5283537b4f6e92689b2116b0f139.1796708058.git.chris@chrisdown.name>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 09:35:13PM -0800, Chris Down wrote:
> Since commit 0d97bae9abbe ("netconsole: register one console per
> target") in net-next, a console is registered or unregistered every time
> a netconsole target is enabled or disabled through configfs. But this
> can cause inconsistent behaviour like this;
> 
>     ttyS0                -W- (EC N  a)    4:64
>     netcons_1churn10     -W- (E  N   )
>     netcons_base0        -W- (E  N   )
>     netcons_base0        -W- (E  N   )
> 
> The reason is that when a read() needs more of the list, seq_read_iter()
> calls c_start() with the number of consoles it has shown so far.
> c_start() then counts that many entries from the head of console_list to
> find the next one. However, this only finds the right console if the
> list hasn't changed.
> 
> In mainline with one netconsole target enabled this doesn't actually
> even really need a race:
> 
>     # cd /sys/kernel/config/netconsole
>     # { cat; echo 1 > t1/enabled; cat; } < /proc/consoles
>     ttyS0                -W- (EC N  a)    4:64
>     netcon0              -W- (E  N   )
>     netcon0              -W- (E  N   )
> 
> To fix this, let's show the whole list from a single show() callback, as
> /proc/filesystems does.

This might be problematic when the list goes over 1 page. In such a case show
simply may not give all the data. Also, if there are sleeping functions the
output can take ages and produce stalls. I believe you need synchronisation
of seq ops with other netconsole and/or console code.

-- 
With Best Regards,
Andy Shevchenko


