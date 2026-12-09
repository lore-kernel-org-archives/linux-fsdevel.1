Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823502;
	b=WXaOXizQZ2kO6GvgEdYUQ1jdmLlKpi1DhMkSnjix+j7KrIrLwGnzUfa3OV1OfJiQ46jh
	 14MvYL9zwIqxe30CQqRabqmC2zm1b3n2F8hP5rBJHkaN9dAIfvm2sFP4ABd83sYj36JDV
	 HrbLXB7a5ixCOX6PsGc4GCjPX8eMAvo23yIP6a+5NvCu1Xzp/8htcyWJ77DbyH/4vaVJ1
	 Nz/5oa7OZEx0D4JHApHRGAx4NLE5YynPC8Pmyol5n/NM2ZVphG3HyjmElCGkEUSFaQ2E1
	 lirOLrHhCZCVSC5y6Q1dkzn+DgvYaAOsCJulWh9zhj0CTJWW8P1fXmRkor1CGujahHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823502;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=h2oHu73WOJEjTC6DzFy7yNF6LiTMEFVGyoFNTf6wN+s=;
	b=U9pxtyoKAIfBAxoWP9k0wzHwv2UgQUM2rjEDe9h6JS6ACCSBKI+UV3dIKyt8gjTut+GR
	 9v8Spx+pONlAeKkKqakdm00OwF1dsOvXP2PILWaCiiUinpPF1qZY/IxnHxIMEp8OY2Qw4
	 PXpjXHC4IW8slyGxpxKHZpMa2Zy69ZfqCSyk+BYWvCH499uaU0pnTc9mxom7Cmx/tVWO2
	 SRDTvgKdcxebl0i/UnNYUoeqj2JKjGAzMraVXv94K6ZqB8+vm9Z8sa40AuWXXaeKYQQnM
	 WkshtEtJcPhMP76JuYnozHyG6chi5bHWSEOEgFBcN34Y6BWlEz4mir9LXUYeTseGQIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=LG2NJTkG;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id 25E27606A32F;
	Wed,  9 Dec 2026 13:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25E27606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=LG2NJTkG
X-MD-Sfrom: zhangyili01@baidu.com
X-MD-SrcIP: 172.31.51.15
From: Yili Zhang <zhangyili01@baidu.com>
To: <david@kernel.org>
CC: <linux-fsdevel@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-mm@kvack.org>, <muchun.song@linux.dev>, <osalvador@suse.de>,
	<zhangyili01@baidu.com>
Subject: Re: [PATCH] hugetlbfs: fix symlink creation always failing with -EINVAL
Date: Wed, 9 Dec 2026 21:38:08 +0800
Message-ID: <20261209133808.19727-1-zhangyili01@baidu.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <4c45fdb6-94ff-4b8a-bff8-7cec14758cd1@kernel.org>
References: <4c45fdb6-94ff-4b8a-bff8-7cec14758cd1@kernel.org>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: bjhj-exc10.internal.baidu.com (172.31.3.20) To
 BJKJY-Exc19.internal.baidu.com (172.31.51.15)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1796823498;
	bh=h2oHu73WOJEjTC6DzFy7yNF6LiTMEFVGyoFNTf6wN+s=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=LG2NJTkGP8YItBveifESAiJ8IF8FMKjzBac8IwQvDEuVe2dd2vVx3+t2BPVx7IpQt
	 wrnVLIGhdgJTiy5pmIeiPBBGp5AcUDFBJYkzP1iZAC+rMhNmSY38UE+jANoB8kL3+c
	 k9AzOMK/4mkBu4QsmFQz/GEPog+NdKypncKDHwrYQpfMMuoPTl6We48Y/Q4Cs8pIiB
	 VnoPOfxnYDhcmxz9rbSslQoStI0N4UCn/8XBHCvK1NsTT1RSE/0sbOy0R2hGVV1Tet
	 dtFbpY8uWZihtZetqFrTFXcFFKHRlm8dvgKtasRYJTlSRjUfzBkvQ4krOXPltggIYr
	 TXAebF3EKboUw==

On 2026-12-09 10:16, David Hildenbrand (Arm) wrote:
> On 12/9/26 08:22, Yili Zhang wrote:
> > hugetlbfs_symlink() stores the target through page_symlink(), which
> > calls a_ops->write_begin().  hugetlbfs has no write path, so its
> > write_begin() returns -EINVAL unconditionally, and symlink(2) on
> > hugetlbfs has never worked.
> 
> Why do we care?
> 
> -- 
> Cheers,
> 
> David

Hi David:

I found this while reading the hugetlbfs code, there is no real
workload behind it.

I think it's worth fixing for three reasons:

1. The -EINVAL doesn't fit. The target is valid, and EINVAL is not an
   error that POSIX defines for symlink(), so userspace gets a
   misleading reason for the failure.

2. hugetlbfs_symlink() allocates a resv_map in hugetlbfs_get_inode(),
   and then frees it in hugetlbfs_evict_inode() after page_symlink()
   fails. A symlink never has any huge pages, it doesn't need a
   resv_map at all.

3. For consistency. hugetlbfs is a memory filesystem like ramfs and
   tmpfs, and its directory operations are mostly the same, so symlink
   should behave the same way too.

If people think this doesn't need fixing, that's fine with me too.
If the dead code path is the concern, dropping .symlink entirely would
be an simpler change; the VFS would then return -EPERM.

Thanks,
Yili

