Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798796133;
	b=yBVZoEcHIiZ98zGfUbQoV8MyMtkNojiPC0DXgCxfF8dfPpquD14CthObCwW+6I+EoiOy
	 yHmBILcxbNKIgtTuvN8QoFYQgVsr8WjuXCi5RKTDicHSwG9XrrMLciIFqyZWWYitQU2za
	 7kHEMngsg/pWIkB1JYL4DEEdd5smaQ7hH2ULsNCSsZ7gTJnAUOtBZGQduHMKcnEd6iyuS
	 DinNx9cJBLMmOCxwK9eJ3dYa/FpR2akycee14ToYdM117bpRfULPKc/oeqXWP2VU0YPVI
	 wJb5eQTNDtTk4vXuiaXRA712OPjgHYS277Q2gKFjfIfLdFTsNrO9/MZjK6eGUesczSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798796133;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=FkjbyDCz1w4cTGbta3YM2vs2Ww8eYXN5GHB98kWNXds=;
	b=IDYf0cZDIyxs9cYz/OnBGAbXXjmyYx60AsEzwHAI4EwkxdC9QEgaQ2zEfamnRM3L6uWk
	 LsXD2a0+Quj8oVq7u6akC8Xaz7Hdra3K63eCYX4VqP3VSwrMPjLZSujRxot5BiMUZzX6u
	 mQeSwPKjrENa6FCigK94sPNSYuf2waFvTUQQB9wl1rrWzuHcOVN8Nt+b0+YhaEfe5dHJn
	 7ULPoQmCb0FcR56+8Rg+xB55XCL56exHcX8C4Zi9flgzyHfRwgr86Ogjq1sok++LG4AbI
	 bbuAJgyUnTwb23Ox6ZAeu2zyDNMA+l7+aTYGJf5FjlJ3T4ftuTLsGoUCqYpcsMoQNHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=GDk39sck;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7FD3B606A683;
	Fri,  1 Jan 2027 09:35:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FD3B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=GDk39sck
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=FkjbyDCz1w4cTGbta3YM2
	vs2Ww8eYXN5GHB98kWNXds=; b=GDk39sck3l7ZQAx+nBPsEnABcrT4GN3lMyLYN
	0xxkOB9fglXoTYXt3KdraLcCnAuWkera+J29dtJPIK5nv5X1/+AtG2A6X7TP2QNy
	cmxEbLlzdCLHPCRO7XpB0gtPoAWVh9iOSC/BuuzSOjhJF0e0iGLMagiooi5GfgNH
	9JXcs4=
Received: from [127.0.1.1] (unknown [114.214.188.54])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgDHUUZYczdronC5AQ--.477S2;
	Fri, 01 Jan 2027 17:35:20 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: kees@kernel.org, tony.luck@intel.com, gpiccoli@igalia.com
Cc: viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz,
 linux-fsdevel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] pstore/ram: refuse zones overlapping the initrd
Date: Fri, 01 Jan 2027 17:35:20 +0800
Message-ID: <179879612053.2089272.13075932643942864559@mail.ustc.edu.cn>
In-Reply-To: <20261230010704.522760-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261230010704.522760-1-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:3pYKCgDHUUZYczdronC5AQ--.477S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYI7k0a2IF6FyUM7kC6x804xWl14x267AK
	xVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r4j
	6ryUM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gc
	CE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxI
	r21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87
	Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xSY4AK67AK
	6r4fMxAIw28IcxkI7VAKI48JMxAqzxv26xkF7I0En4kS14v26r1q6r43MxC20s026xCaFV
	Cjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWl
	x4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r
	1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_
	JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCT
	nIWIevJa73UjIFyTuYvjxU4hiSDUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARESB2s1lCiQ9gAmsn

> The fix is to refuse to register a zone that overlaps the initrd, and to
> say which one was dropped.  Patch 1 adds a helper that reports the
> physical range of the initrd; patch 2 uses it in the ramoops driver.

Please don't apply v2. On arm64 QEMU, the initrd started at
0x50000000, halfway into a 2 MiB no-map region. Reservation failed
for the whole region. Skipping just the overlapping zones in patch 2
can leave ramoops using memory that wasn't reserved for it.

Assisted-by: pi coding agent (LLM) for test review and drafting

