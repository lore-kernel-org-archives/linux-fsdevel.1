Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424777;
	b=gejVMIYxC84IDU0yAR8YKUwWlJMdCVMEHWE+TktnsSr1E5XdBj1Wss5fBuQHxq1fMkXT
	 3UC1/7rw7pn57fD/AMza6MoANn2FMM2ZUNaNt+uHB1hyI/PtsCaKJUJEUmDohWDp7mcAq
	 LZz6r/jt/HDPaNHSUGlRu2bgDx3schkAN8x03tl9actCht6BF2MjhGszILg9G13OtIlVQ
	 A+ExlMsvYCmJL6fmwierbwxDHwJUdcckLlP+t56N9Y5xCIfvT3XCTo8YkBGFjKUnn4Ixj
	 Rp/awsegS8Fb3ap0NUjdQu9O+3Pg6z8Pj8An21Ioo4JoKWiDOmvLnBnYNAom7XUSdGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:From:
	 Content-Language:Disposition-Notification-To:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zmGtxa6M0P3H5O3FcPdAIec+Cqg35mz6lEF1ECYeNzM=;
	b=Dhjm/Lalm0mudm8EfjSHuCAif3VdVvNSIhiVRDxU9OHfl6uE+rqB+UNZ03TiV94MHOVT
	 98bYEExENPnWLiieUKGKn6TIxFLqOJ2z9ExqoTdrSpXBxaxnGZ9isth28QP8XT3Aoz8Xc
	 IOmhWcJokI5t8cSGJSCrha716Rk+mpAucz2M4nOX4Lq3bQ0/ZyGJieUYWI+EE1qc5cNsJ
	 r73FFqLTu8/BMwZj2YWi6paRRVZv01Lvw+EZSmjTKsp7kXStk3iHEuMIYP3YiP6fOKf44
	 p/8ACt++tMw/Ais4Km5xrOdA7RZq7yTccwGpmri0l84KLdhemdlG2qr2gxQhLbIZBcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=we5cppnV;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 829D2606A321
	for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 12:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 829D2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=we5cppnV
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so17437365e9.2
        for <linux-fsdevel@vger.kernel.org>; Wed, 16 Dec 2026 04:39:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797424776; x=1798029576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to
         :disposition-notification-to:content-language:from:subject
         :references:cc:to:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zmGtxa6M0P3H5O3FcPdAIec+Cqg35mz6lEF1ECYeNzM=;
        b=we5cppnVGZn/tVBsgP/KDJdfg90lcS9RoLYb+1vUn5skZCjDm44BCmVcxV4rAEjNkc
         StKZkUUWraZEyhKKtTnXHTlfv84/y4kua+OhALNS3/mXKE4SwWWXPJhd5KegjRRfZyM6
         ZVQSDn0K/cK1EbdPAGos16E+pn+8nYqXrAbWSR3imRSicLxzwZV32KA29cfUP4qxNa3M
         xm8mTQ4hEp2F+gU1wld0n7IkTlk2VFsWS5dQLCEBElIPnLeeoGHQLxao+Frhy3aYIAH6
         WA4OltIxoW1RPgXWLtH9AckBgxk7fZPUKcRcwcbtZuw+RT/ZCXuxzW1M+MApXTFYDWEi
         2enA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424776; x=1798029576;
        h=content-transfer-encoding:content-type:in-reply-to
         :disposition-notification-to:content-language:from:subject
         :references:cc:to:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zmGtxa6M0P3H5O3FcPdAIec+Cqg35mz6lEF1ECYeNzM=;
        b=IMeSb5te2Dsh4pguvyFH9StB1FZwMBDiYcu70iGOq1eXiRsW0gHyPqWfi3TxezPrxL
         pbSaM56Z7FfynIdSjhll93ETOJlJGsKqwR2EkKmUzwkBGMlauRcLx6ooy6f1OZJNtwtH
         aukF1Bti6oImZT74Iiur806hb3KdTLXub6ICf24/o6zmgxS2lquSdgy6Tq6V2sIRdwOe
         aIrqjwuYykX5eg0uqztLbURimzC7q2k5orlXoYPheYiy1R/Y908XQbAOWPZmst+hybVH
         DxX8sCnUYY05qxyITfPqV6KcyGlEI6+Gambd51FX97Y+04i/C639wXoq8zxUDTOJThvn
         XJXg==
X-Forwarded-Encrypted: i=1; AL+hErH+biM97MaW2AJiYRmANbiYdi3f8z+nz0yW7pXBwOvfx5MKPSk725RBowULWC2WVLmQdMuhqLVUO28qqY7F@vger.kernel.org
X-Gm-Message-State: AB4q+uGF2dmgcOyVAeqmo2w/jdkXNpxKLtc2YfIaew6ywz718mTVME5S
	2KjLKu5YnjCmOTSu5Q43THzuZ75VIzaXkPSvDNZDmuw95lfsdVN0/vgP
X-Gm-Gg: AZFdTZejfeCMf4NTUnWppT6gpUb1emtXttUONZogzN4v8tLXueakx0FOHmkgosYPtkU
	GB4ksJO+/TqFYL+E2OHcPxlZJXQs44HWbi8UpkcV/p51jSUra1kILBnimn0pYbJ2OnlJHWUCS8n
	EeANaoYhCkQcJwQVGkozS6+q/BPEQTo7C21qHg1eHknnDa/UN/Tf4BpVPRM2+vNMHv/qgfahOxf
	GbyYHP/k3NshQ6flgkhXuLmvbm2yQwsQUDVVIEtWSJF+18v4uLsDTHTPuVzb/sxtVkWdRzc4aaD
	HmMdJbnwyQ9ZnaAvzEKhce4J+mBKh9rBiTX3VvrDFR2RMWNnWjiQmpsOExRC/jEnwntIslLbk/D
	8kppoZv71sdbhlM6RtndqAbSIklKZ1pfTDMBLVHWh9QNnhk9O0WXUgzzlAX95DqLU3SbsJQM0pd
	0hYY/znwZ1JeVfR4QPkUZ8ojd1caOLP75LIG143E71yndlGBJdsDmnR2D4igdOMt+d5XxOw3+df
	erSImtIwdA6E/ffrQw/D4mEoRWF0nATwM/YR2mr0mMtfqXq63SHEvJd7Z++az3UsTShwXiXMPRt
	rYbozX5JGRr4AcFdBMIAbBkMqANdhgq06dywKsUzEqbSGg2cBtO/81XtorJTaPmpboP3UBvc/0W
	7isY+KEHapkq2LjCwfjEzD+7ethp2YXe1djdE81mBRCjrYnLUE0fvl7BBKZuX/lAimpvKrYRBVm
	l5hOEwbtbIOtI=
X-Received: by 2002:a05:600c:3acf:b0:4bd:9759:e14 with SMTP id 5b1f17b1804b1-4bd97590e96mr15625635e9.4.1797424775619;
        Wed, 16 Dec 2026 04:39:35 -0800 (PST)
Received: from ?IPV6:2003:104:8f02:f300:cbce:f0eb:131a:feb0? (p200301048f02f300cbcef0eb131afeb0.dip0.t-ipconnect.de. [2003:104:8f02:f300:cbce:f0eb:131a:feb0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm5614172f8f.40.2026.12.16.04.39.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:39:35 -0800 (PST)
Message-ID: <27491206-55b1-4181-a5fe-cd52e12e081f@gmail.com>
Date: Wed, 16 Dec 2026 13:39:34 +0100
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
To: Qu Wenruo <quwenruo.btrfs@gmx.com>
Cc: wqu@suse.com, linux-btrfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-xfs@vger.kernel.org
References: <cover.1796980162.git.wqu@suse.com>
 <44f8a0e51ade16834e057e2a2bda78873f023177.1796980162.git.wqu@suse.com>
 <30e14803-02d1-4426-b620-6ecf3451387d@gmail.com>
 <ac2ca687-55d6-4066-bb41-46be0a3d3be8@gmx.com>
 <ac2ca687-55d6-4066-bb41-46be0a3d3be8@gmx.com>
Subject: Re: [PATCH v4 2/2] btrfs: always bounce direct reads for inodes with
 data checksum
From: "Saverio M." <saverio.pub2@gmail.com>
Content-Language: en-US
In-Reply-To: <ac2ca687-55d6-4066-bb41-46be0a3d3be8@gmx.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Qu,

I tested both v4 patches on top of btrfs-devel 6fdc6382d96f in a QEMU
guest, using the reproducer from my original report (RAID1 on plain
loop devices and on dm-crypt, with and without workqueues).

Without the series, every shared-buffer mode returned EIO, and
follow-up direct reads found bad copies that Btrfs then repaired.
With the series applied, all modes completed with no EIO, no checksum
failures, no repairs and zero corruption counters, and both scrub and
a full-file verify were clean.

Tested-by: Saverio Miroddi <saverio.pub2@gmail.com>

Thanks,
Saverio
