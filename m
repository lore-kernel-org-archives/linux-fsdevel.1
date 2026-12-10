Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796922925;
	b=QBV03b83PZHzRQ8nBC4bmPm6L8FWbpvoZYsx9MQihijExuucV7X1ry+Q549CYT4vd/FL
	 NMupLi4piIhaZhgXF5rbeV3Nnhs6znFdVaumiKQMKVQ9uO/sVKCBTbQXReKujguDOZ1aV
	 w8LELimhOQdHcKIscdqvO+b+QmPGsioorRdoPF3CRMmE1OaKww3oKuAOak5/WVeznKY86
	 nlyc3oicHl30CAgUZDtXbz0OuY++Yn0IiaxebUBIMYPzZbcLFKbX9Ru8fFViO1d4i3V+a
	 DtF8hdKyAxNz+1sLjgwrSR3p2fxGW80wKguHu/+GTHTo8iopiMKZAtjZLggMIL1uHPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796922925;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=8M1ZhU4RIXm6+Fg5rfXvDkNDuhk8sbg/yfei6BOBWos=;
	b=2INOd3MQNJ+ChxsCLoJEnaveP9sU43Cj88UMeiYTjRdssUbwlJGAAzFqxtsmrtucJVig
	 ZeJEbn5XVavqJ+radKpn4er1UPlGOYwJX5/kokXCTrMjTSomMp0+Gv81oyi1goA9ZIbTK
	 j3v2c/wg2ek46kRlRywJk2AY9Lrqq5Y3SAQN1HX0HyRvIaSNUva+borWzUilZy0YQuwtY
	 DDo5pLpR8Jd1bhg28gMDrA/DwaCR7vgYiq5L0yiy4T/l/mCN0FVMI1CBh0yCv5uGZ3oso
	 P2nFiS9AMINWcgWbdUKssRJIKj8N3s83F3FZeuoWhhNyJoBi2823j1Gv2jVGeK9QmLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lO0+wPhn;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C91606A31A;
	Thu, 10 Dec 2026 17:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67C91606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lO0+wPhn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=8M1ZhU4RIXm6+Fg5rfXvDkNDuhk8sbg/yfei6BOBWos=; b=lO0+wPhnIHbS7UQWXqXpkgIXhD
	vTEb+B3rXJN/4UBJOyQa0CGt5WD2hJtdQk5Kd4kZ5nbPBxdP/Y4EZYvBCJSYEE11Pc0FnKtCFflgI
	6Wogz7q6IMg6/R6hCncdhUZXzVYQD6D0rroKSo6TfSkWesDlZDtjL3BDvLeCWvyFbbf5SX7E49axT
	WJF3Eh82CPvf4wAZ4fDFGn793rGjwmYErXlURF90tQdzzi2rbdNWZvTlXsSvs3/e9HNZPnCZFl7mL
	qaql/pNt/JvolRPdLc5j7ucpmz2mUH1g+NEtwQC3djZNUGVx2oalGaxqCk9++Ize8AZ+P6BzjzoXM
	NSCkYfjA==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhjo-0000000G707-37Ob;
	Thu, 10 Dec 2026 17:15:24 +0000
Message-ID: <e9a8ec10-a9d8-4b80-ad65-ce41bd426822@infradead.org>
Date: Thu, 10 Dec 2026 09:15:24 -0800
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] docs: filesystems: proc: Document the nbcon flag in
 /proc/consoles
To: Andy Shevchenko <andriy.shevchenko@intel.com>,
 Chris Down <chris@chrisdown.name>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Petr Mladek <pmladek@suse.com>,
 John Ogness <john.ogness@linutronix.de>, printk@lists.linux.dev,
 kernel-team@meta.com
References: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>
 <axq23AxeeYscXREW@ashevche-desk.local>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <axq23AxeeYscXREW@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/10/26 6:27 AM, Andy Shevchenko wrote:
> On Wed, Dec 09, 2026 at 04:26:48PM -0500, Chris Down wrote:
>> Since commit c83a20662dd0 ("proc: Add nbcon support for
>> /proc/consoles"), /proc/consoles shows an N among the flags of an nbcon
>> console, but the table in proc.rst was never updated. Let's do so.
> 
> ...
> 
>>    > cat /proc/consoles
>> -  tty0                 -WU (ECp)       4:7
>> -  ttyS0                -W- (Ep)        4:64
>> +  ttyS0                -W- (EC N  a)    4:64
>> +  tty0                 -WU (E   p  )    4:1
> 
> Does this excerpt hold the syntax (exact tab and/or spaces, et cetera)?

I checked that. LGTM.

-- 
~Randy

