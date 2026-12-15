Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340002;
	b=kkL8ECrrYX+FWEXeHQq1K8XBwzxNAKzgpnVxSc8eQHN+ZzYkLo5q19RvjITcQgUcmUkn
	 afDXO8SuaPxXxNjwQNomrC5qlEeTArhWZAD0DRgLWbfMUbPE6mpo+EtfVVk3k5ppVEvwz
	 d5KnuudpkhlISajZP29bdRSXYaleLubjWXIG1bLEWY/d0KeZbS4Glf9caNIl6rjEjkbVH
	 YDKJUy5b3tqCElTLOl3VYhllUJCyfVu5qsfqKuM9KN+qJ4aRcQGiSQapvPpMtIibOeJL2
	 dSdDzDjDzNX4bdxtpG1XPRE7IbXd4EyYB/YVR+ul4Lkjuy8LkdYiA2cubiGYargA1ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340002;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 Cc:Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:CMS-TYPE:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=FL6EMg5mLvpmQa6zIZdV7KtFNXWxS7NyuaTYuQV9c7M=;
	b=aWhpd+S08ijUufpIeaRDVLSg2BpIUFmQoXqjtFjp271fkfsM9GJXRRJmwQE7t28mJAv8
	 461rRFr8eMoQztCbvnX9SSU76RmcCCcmsvbz6fGLdM5yLJx4uJ/PFEKqHt6sFUFwEQBKW
	 qcCJHjIU97SG24CqsC+alLOkYsY3HGKsgvHME685osRCp7iNr2zwXHM/TAJQl30hDI7We
	 Y/8NJghbgHQKMKm1cyTYGUYp/lWQlcZLuW2srLqe5kj1c0MGBjm8zyjj7N4zCebWj9+se
	 iPTHJyc9KIcFkDO+k5BYyP1zmy7wq1y1ri363b0EpygwNz0Ukp1JxkH6Uurp9BGsQcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=FpgmBzMt;
	arc=none smtp.remote-ip=203.254.224.24
Received: from mailout1.samsung.com (mailout1.samsung.com [203.254.224.24])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C79EB606A321
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 13:06:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C79EB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=FpgmBzMt
Received: from epcas5p3.samsung.com (unknown [182.195.41.41])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261215130638epoutp01880e0eddd17c5f10001f7b266abef056~xbzS_gFN50310703107epoutp01F
	for <linux-fsdevel@vger.kernel.org>; Tue, 15 Dec 2026 13:06:38 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261215130638epoutp01880e0eddd17c5f10001f7b266abef056~xbzS_gFN50310703107epoutp01F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797339998;
	bh=FL6EMg5mLvpmQa6zIZdV7KtFNXWxS7NyuaTYuQV9c7M=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=FpgmBzMtMXJXapOX276Od4WX7K2xXaTrHVjgdWURWDc4pnu6qeQxFo1RywBDQIeAy
	 eoTXYBr0ZwkYWfUtriEDZXCQNnxXcWpQWViFaEKsVR2jhnmUy97Tdd5n0VMOH0Vu7Q
	 GxdjbC6iUtt5Cnpzck1IwihTtcBl2EWYWKZZwZXo=
Received: from epsnrtp01.localdomain (unknown [182.195.42.153]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261215130638epcas5p18d36eaa1f111025361e3a6f5bc940964~xbzSc4VPS0549305493epcas5p1G;
	Tue, 15 Dec 2026 13:06:38 +0000 (GMT)
Received: from epcas5p3.samsung.com (unknown [182.195.38.87]) by
	epsnrtp01.localdomain (Postfix) with ESMTP id 4jpckj2RPVz6B9m4; Tue, 15 Dec
	2026 13:06:37 +0000 (GMT)
Received: from epsmtip2.samsung.com (unknown [182.195.34.31]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPA id
	20261215130636epcas5p35f99f7871d90dc79fa548f3915cd4711~xbzRWzKOo0601106011epcas5p3Y;
	Tue, 15 Dec 2026 13:06:36 +0000 (GMT)
Received: from [107.122.11.51] (unknown [107.122.11.51]) by
	epsmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261215130635epsmtip224a11f5933ff07d60429869dfdd38316~xbzPtwKYC2799527995epsmtip2f;
	Tue, 15 Dec 2026 13:06:34 +0000 (GMT)
Message-ID: <8f754dde-7f2a-42d7-9d98-a709b151a8e4@samsung.com>
Date: Tue, 15 Dec 2026 18:36:34 +0530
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
Subject: Re: [PATCH v8 0/9] write streams and xfs support
To: Dave Chinner <dgc@kernel.org>, Christian Brauner <brauner@kernel.org>
Cc: hch@lst.de, djwong@kernel.org, cem@kernel.org, jack@suse.cz,
	hans.holmberg@wdc.com, linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, anuj20.g@samsung.com, gost.dev@samsung.com
Content-Language: en-US
From: Kanchan Joshi <joshi.k@samsung.com>
In-Reply-To: <ayBUZVZY3_BdfMtd@dread>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261215130636epcas5p35f99f7871d90dc79fa548f3915cd4711
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261214204122epcas5p4366c99ecc9cce8a0f94b6d8cd8f86b01
References: <20261125083313.106334-1-joshi.k@samsung.com>
	<20261211-werten-distribuieren-sagte-71f8def036c1@brauner>
	<CGME20261214204122epcas5p4366c99ecc9cce8a0f94b6d8cd8f86b01@epcas5p4.samsung.com>
	<ayBUZVZY3_BdfMtd@dread>

On 12/15/2026 2:11 AM, Dave Chinner wrote:
> I haven't acked the XFS parts because the author has not been
> responsive to requests to change the XFS allocator alogirhtms that
> he is hard coding into the write streams interface. I have use cases
> where being able to direct the write stream to specific XFS
> locations are required and the hard coded allocation policy would be
> harmful.
> 
> Hence both the userspace API for write stream vs allocator hints and
> hte XFS allocator policy/algorithm for hints do not actually have
> agreement or consensus for being generically useful.
Have you seen the response I posted at that time (in v5)?
https://lore.kernel.org/linux-xfs/ef9844a0-3a9f-48e4-8092-2de2e03db1c8@samsung.com/

In short, generic write-stream interface is for fs-agnostic 
applications. Xfs tool specific usecases should rather be served by xfs 
specific ioctl that can take agno/rgno as input.
Something like:

XFS_IOC_SET_GROUP(fd, AG/RG no, flags);
To set the 'hard' allocation-directive so that all allocations happens
from that AG/RG no and ENOSPC if not.

Given the separate requirements/contract, it is a separate project 
outside of write-stream (but above new xfs-only ioctl can reuse some 
code that we add here).

If not, do you see a way to reconcile different usecases and serve them 
with a single interface which is both opaque/generic (ongoing direction) 
and explicit (xfs_fsr like usecases).


> I also note that someone recently posted a whole 'XFs allocator
> policy via write stream control with BPF code' interface for XFS,
> which largely smashes over the top the hard coded XFS
> allocator/write hint stuff in this patch, as well as adds a bunch of
> new XFS specific ioctls to manage.
> 
> Hence I'd say none of the XFS side of this series is settled code -
> there are competing implementations, no consensus on allocator
> alogirhtms, multiple user APIs, etc - and so I'm not sure any of
> this should be merged at this point...

Maybe you are talking about Naohiro's series [1].
It is not a competing implementation. It sets write-hint (and 
write-stream) on files using a BPF policy rather than application. For 
cases when modifying applications is not realistic. But write-stream 
placement is still done by the filesystem allocator code (AG/RG 
allocator) that comes from this series.

[1] 
https://lore.kernel.org/linux-xfs/20261201043452.3866039-1-naohiro.aota@wdc.com/
