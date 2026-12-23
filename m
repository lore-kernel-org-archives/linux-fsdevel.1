Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032931;
	b=Nyo5IFTZq0Sy2fCDTlZGOD5jNe1omekMQQoTeqR72GwuCbUKux9SnxFpGtPgRHHc1xTE
	 T3h++U86mubO8wYjzXhUGWhqH1VufQihYEdm1SLRtLhQoYTzF8DCgSAJGAfcGuNJdyAWx
	 CZrzHQMc/i6mCoXXqo0TcjKMRu4aeg3BomkofhN+/IjVvHUg9xyDhF3Bt+iKLrWZ9qGZn
	 p/VvvxX5I6EQtumOsDuui7RiLvK70mkyiutAzn3+r0cPQAV89azbTdive+oj57JM1lkjm
	 UNaKjEm/7Ary6qHdpEKyv4v9zZ3aQnx0yLU6OZBkkdz0kUPJdqgoptLXSEgWTeCAupQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032931;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=ybknLFnyAU+Ibgr/JwENKqncpx8GCB6HqnBrzioQfL4=;
	b=hE7XLg5ukxfQepjYWdo9PV8kSG8FUTg/RadA2BhVCO8eJs6jHgrFfAv6DS2w59EYyoCp
	 9KWWkDpz5iwmVZiQv7Rox7DlVSJBRFNW7xyzzWDdTNB858TPnS3vSqMS6qPG4b6aeWqlY
	 yGVdCQxjA4YGDGLzy4fMM6+PCk3dM6KsITJXQHgz6oNFA49YO/5A63+E8PBI1Mvav84x+
	 xdsvIVo26Xt9Pb97HtydmtcwKFj0PpEM4qhMBzdOBc1OFlyMpQj+sOyZyxxmE/Q5HNv8Z
	 3uE3SXOd1l/0OABxtWmQgjKiorwxTGnI1MvcAWBSoCR0BhTAPYgySfOwv6LwvgUFZPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jmDXkp9R;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2342606A31A;
	Wed, 23 Dec 2026 13:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2342606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jmDXkp9R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798032931; x=1829568931;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=ybknLFnyAU+Ibgr/JwENKqncpx8GCB6HqnBrzioQfL4=;
  b=jmDXkp9RWqCBg8W1heEnDXrLqRnm082EI5bx72E/RmEEEJwhkuyU1uUb
   MZ+uxroT0eClBMw7/DqsmUhwwe5w+mcc1nmJtmnwppg9m05cs2w1HIyCL
   8T0It+kpum0AoVnCtx7sYbTSPnrcmvOnUKJCXSUeQl008tUPa8E35HKBM
   +stlYhxWeCOK0tpRAbT/27ckq2zXuxV1DZTpZN0M9vqBNQhGA5yhe53Bq
   G7dCkMpZ3rT6pJo3k7OGLKe1cG1sdIcO4h8BCNuXCl2Y7yvaN1jCEzEJ7
   iwx8701lq6YcjfqQGqp0qY91/t8czACFGtuOpLxLAAN60fyYtLctncGDa
   A==;
X-CSE-ConnectionGUID: rsNxTDTKTMS4MAplEB1DZg==
X-CSE-MsgGUID: qU0kMU49Qw+AHREbLJqAKQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7169701"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7169701"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 05:35:29 -0800
X-CSE-ConnectionGUID: 8VuAvvdzREaGnqiA2d9nFQ==
X-CSE-MsgGUID: sH6ZkOjrSkyZtiGjvfY8mg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19377864"
Received: from zzombora-mobl1 (HELO localhost) ([10.245.244.189])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 05:35:27 -0800
Date: Wed, 23 Dec 2026 15:35:24 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Karaoui Mohamed <moharaka@gmail.com>
Cc: jack@suse.cz, brauner@kernel.org, W_Armin@gmx.de,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] fs/nls: annotate wchar_t stores in put_utf16()
Message-ID: <ayvOHMJ6uPZlBHho@ashevche-desk.local>
References: <20261222134959.2148853-1-moharaka@gmail.com>
 <ayqTLX6ZwHcLCDZ8@ashevche-desk.local>
 <CAEEuMqeL+huQsGMnxye7z-qvdd6uS_YhvSdUJu30mn-Gw4AOBw@mail.gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAEEuMqeL+huQsGMnxye7z-qvdd6uS_YhvSdUJu30mn-Gw4AOBw@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 23, 2026 at 12:10:30PM +0100, Karaoui Mohamed wrote:
> On Tue, Dec 22, 2026 at 4:11 PM Andy Shevchenko
> <andriy.shevchenko@linux.intel.com> wrote:
> > On Tue, Dec 22, 2026 at 02:49:59PM +0100, Mohamed Lamine Karaoui wrote:

...


> > > -             *s = __cpu_to_le16(c);
> > > +             *s = (__force wchar_t)__cpu_to_le16(c);

> > > -             *s = __cpu_to_be16(c);
> > > +             *s = (__force wchar_t)__cpu_to_be16(c);
> >
> > Hmm... Why do we use __ versions of the byteorder macros?
> 
> As far as I can tell they come from the original put_utf16()
> (commit 0720a06a7518), I kept them to keep this change minimal.
> The unprefixed cpu_to_le16()/cpu_to_be16() (and le16_to_cpu()/
> be16_to_cpu() in get_utf16()) are the usual in-kernel names, so I am
> happy to switch to them.

Basically the double underscore variants shouldn't be used by mere callers.

$ git grep -lw __cpu_to_le16 | wc -l
58
$ git grep -lw cpu_to_le16 | wc -l
1441

I think those ~50 cases (there are includes also counted in the above output)
is misunderstand of the use because the header for the converters is
asm/byteorder.h and many miss that fact trying to use linux/byteorder/generic.h
or so. However, I haven't checked this theory.

...

> > (It's not directly related to your patch, but just an observation that might
> >  need some clarifications.)
> >
> > Also with this, interestingly to have get_utf16() returning unsigned long
> > instead of wchar_t.
> 
> Agreed. put_utf16() takes an unsigned and stores a wchar_t through
> its pointer argument, so for get_utf16() to be symmetric it should
> take a wchar_t and return an unsigned.
> 
> Would you prefer a v2 series (1: use the unprefixed helpers, 2:
> annotate with __force, 3: make the get_utf16() types consistent), or
> should I keep this patch as is and send the rest as a follow-up?

Yes, please.

-- 
With Best Regards,
Andy Shevchenko


