Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644526;
	b=ZTiNlbXwio4OZJm5C4CUw3gkTPtKUVE1ovplNHdFe5o3cG9ODIbl9AqinyKR2664x6D9
	 CZuCo3Cs1fwLBEucjT/p1rGjxtdeqdCbtNHFaWr8Ju2acXURmZBvHxQj5pBSBp7c1r0ZE
	 TIVe+HZeEav9tPT1i3OstxvDFEL+ZbISMSneNDFYFy3/nogyd8ahW7TussnoRskpZpdLl
	 uoUCBG+3FA/Go4OzXQKfkS6oluUtF0WNFei4uC86E6aMss+QmJp1tFXMIDiDXcZ2KOJmS
	 +cX5A9eqg8rbeCmvLrHnMzFGpKxzTbFXZkSp0yuYlbm4R2ACSkEaSUB2irrJpPCXfMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:Date:Message-ID;
	bh=e5kWsMISPypO9fQjLjVU4ScBBTx7E8PyIusqL1f65XQ=;
	b=OL+M8SItUH0Kw+HPqltyw6za6NEejbgcyDCFDHV1AHeCauLsi36W5eitXK/CY4ezIrGg
	 2QtuZBemEiUyO9R1IbC3AoEEi6SCaEemWa3Si4U6FMgIUcM4nVTkPMYGca5uAawz0GVP3
	 S8Wy8lvQBI/YK+pZVx96+c/SHMmyxHlUKkMBAfR+TnaonDWTq244UJVsZuAlq/GgKGwGR
	 keGYtiiIX+lW1qQRjZAY/CSj9wgPgDsHt6Z95qbVXKY2asFfmMz/mpUjMNmgA4xg9eLs/
	 nfpWWdsBQ3Mf99Hr4uq2iRUQDUst60YkTwoYTCrIF3NmhJuLR3MxSVu3obyvK9gzBsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZCjJULU;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7075B606A321
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 11:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7075B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZCjJULU
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0414c1062so18775765ad.2
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 03:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644526; x=1797249326; darn=vger.kernel.org;
        h=message-id:date:mime-version:content-transfer-encoding:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e5kWsMISPypO9fQjLjVU4ScBBTx7E8PyIusqL1f65XQ=;
        b=DZCjJULUJDugU0mZCe0WSOv5o81NddlyUdk3uonWUWzrEBGQiYLmtGYXYxdwaGwYty
         uxYD39ha0zuSyhnL/xwokV/9bmmTBTBXEGldvbTap92Z/u3htSZfpD6K0ge1VzVwVsvs
         QEufuVHe9EPaEDF/ZkRIyjeuqWIC8un8JGQmBj8QMuYbUSjrKHbCJIf72DZoT2ZM/wP9
         hN2Sr1tKXmUL/NGz2/malohnrnRubu0Osq2prXKL0Kq4NhPj+EPJH+Tz8287I46Ezj2b
         zsWUPrjP7PkiUjAFKtnFvvGJKwP+DTKHYfDh08gTaKU6y8rDiAN5s4TOlFmQl/aewiXQ
         O/Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644526; x=1797249326;
        h=message-id:date:mime-version:content-transfer-encoding:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e5kWsMISPypO9fQjLjVU4ScBBTx7E8PyIusqL1f65XQ=;
        b=0T6qpB2VogGMzUUfObVUqroz4xwB7d0AmVujb5V2S3qfbhks+vu+WYJqNiMY32jhUB
         l8Y1c9i5KqAJDcHAIOjNmfdzNjWviwe1ORFcEM1IFp0vWW8hAn3dGlcKFAQzJYrLnmiq
         q8TtZ+ZYicTmivr+MCVdlU4mypMIfUGHp79jRaNNZlAHxhEjuXDrACC+lXnBK0gO3ucY
         0guoOYAEnKZqRRWwnu2Ij9kqq5CUMftR/XGfy8/C2in48JUo+W6zg/9fEQhE5qVYQwWL
         oeuu8w7QwTQlRi3CG1M2TkEVNgk+5tHwflNS5pxzjUm3KX2R2MxqHdo1n/nPcjDEQSs1
         Yh4Q==
X-Forwarded-Encrypted: i=1; AL+hErEskGsvuiB+3l9cWfKtYkikJadjuWIV9VUQfQFsF150Q8Bu4VRcik4++z+bNHiRQLBnBQzpFiwnMlo9VrM/@vger.kernel.org
X-Gm-Message-State: AB4q+uE/oHx802o502doltt2cKxWv36TRMP+uz3C3vn5AAIAPHnblDwY
	BKgRLMrk4E2Gn+thkHFtWM4lFVNQDPHZigObZ0W7Vd1kcIIFkMITa4GW
X-Gm-Gg: AZFdTZegH5FQ4pK4uZHnjy96DZYJjbL1zhZNYZsnQBmp227NIuWmj8toYytw1VFxzJl
	ptZU0nX9knzUwdpozekCt4t9nHjDXPKHSprmsnXjxatAbwG/t0yI6Y0Z1wQH2BO4I99LH8lFJ1J
	7wInU5s0Bsfm6PHUfKRx/K/k+AjFjl3AgFz5V+0fsL+7WtFe0mVDJJvZYz70PuVRAU7+gX+X9L0
	T2n+/Yx+QwiDOKhXdbA/3OtK6T+EwGnxgU2O8TT4dJxNSKAct/Jq1d2Fq+lvU29aBegsc9BP+Fs
	YGoGnU3pe3AEslT7wVPUXQyXPWFHrH9LUrnWsboSv9a2fThl2q47VbgHjJf8dWJD4A3nZDCzOQg
	TEoRNx3HCfxbHNgD2XANuB8H9c9b3cwjQpFRzxuZlZjP+sZSZwACMztqLt4NBXmPV/FL6y0p1Yh
	LEhZDxFQDk1dxLFFfa8ur2Chf+VFB54dJOnjEhWEyp6wZKEU+GVjYedKm59yn3q18++CxasC2GN
	iS1osCgFt7ghN68DqSkT95Vo8ogQ2fNNi5zUXrzywu+5Dzw6v2EefPPonEko8Z2t3SPv9rxAg9Q
	IrSLzrSOo9jzaDXh6Iy5HfevklbdVcVjVPR/7i73hDTPY63NQVDeQMBxTUrllF/t
X-Received: by 2002:a17:903:46cd:b0:2e9:9a19:c43 with SMTP id d9443c01a7336-2f1ba16ba0fmr91828335ad.15.1796644525566;
        Mon, 07 Dec 2026 03:55:25 -0800 (PST)
Received: from DaejunLaptop.localdomain ([98.98.232.245])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78faa33sm48934385ad.13.2026.12.07.03.55.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:55:25 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: Christoph Hellwig <hch@lst.de>
Cc: daejun7.park@samsung.com, Chuck Lever <cel@kernel.org>,
 Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>,
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>,
 Tom Talpey <tom@talpey.com>, Carlos Maiolino <cem@kernel.org>,
 Amir Goldstein <amir73il@gmail.com>, "Darrick J. Wong" <djwong@kernel.org>,
 Dave Chinner <dgc@kernel.org>, Sergey Bashirov <sergeybashirov@gmail.com>,
 Christian Brauner <brauner@kernel.org>, linux-nfs@vger.kernel.org,
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] exportfs, xfs, nfsd: map a whole pNFS block layout
 in one ->map_blocks call
In-Reply-To: <20261201082114.GC26856@lst.de>
References: <20261126-xfs-nfsd-map-blocks-v2-0-6d85b1388739@samsung.com>
 <20261201082114.GC26856@lst.de>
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
Date: Mon, 07 Dec 2026 20:55:16 +0900
Message-ID: <179664451664.3.13114189307625651250@gmail.com>

On Tue, Dec 01, 2026 at 09:21:14AM +0100, Christoph Hellwig wrote:
> On Thu, Nov 26, 2026 at 10:52:24AM +0900, Daejun Park via B4 Relay wrote:
[...]
> Can you supply a git tree with all the base patches applied?  Right now
> I have a bit of a hard time getting everything together..

Sure, here it is:

  https://github.com/Daejun7Park/linux.git xfs-nfsd-map-blocks-v2

The tip is db9554c06019. It is nfsd-testing at 6f174a0eca19 with four
patches on top: the two fixes posted separately (nfsd max file size,
xfs delalloc past EOF) and v2 1/2 and 2/2. The other two fixes are
already in that nfsd-testing.

The xfs fix in this tree is the posted v1, without the changes you asked
for. I will answer your comments on 1/2 and 2/2 separately.

Best regards,
Daejun
