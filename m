Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031253;
	b=xI+qDukRWJrYYN8oicrNXU45e0eAclSfJEttkCP8WQD5e14CPEU3X4SMFOyGRG0LGXuA
	 +mxlsMQCqsFL6lStJ6U0afJOorecLFeRuJltCz+MuKmNiFcf+6eu89XEeYsz/2Bo7rvqz
	 QyBT97LEobR58XipyyAMJttILvId/OgH0YhScNtmpCp/hIMTbudoYJk/beumDpG9Xe6Uv
	 0BAeGx6oFWD2vZB/lRdza7mPGErcg6RvIKm76QAWi8myKTA9GPFkumAgsAM+CP8rkZ012
	 rgQcOSn/TITKPNb5y9wNnlfoVBJPsrieKzXJmUSt4x13z1x42w+b2/hEswfVgrR/ZNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yubjUdLOAnwdmV61T2shqD6JhRlcZKnvENY68gG8MI0=;
	b=kh3gV7+DS5dq1C5ivI+zjQx/zZ1Qd4IQZxx4s0mhZB8ZnWLca4BkwyRhVtKpZ0f9RRCS
	 ad3mYbRxCAayX7VMHa5CBRJU18wj7W4A7y7zStIxZT1y8BjJzAP/yMdGBViVcTMh1KAmS
	 Z1DlrYQXU8OkxY0vI0TrnjsGmO0yVaLFjQ4Wn5TNyM6O5VsaXA2SjaKbt2lT1dUHL64n2
	 LflgVTQXt6c9YdWifxLxK8JxKCnipDlIX9f4/BUMHM81ZnYBzNFMzmW02SR8Nl7hdCDUy
	 Wnqdjy5HfeXbxdK5TxZDFguBhvVtqHEVp5DZ3RIbBe/I6SRVQCdSHrQVmqxGqiAdKMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BvrdIeuV;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3212D606A682
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 09:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3212D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BvrdIeuV
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cc751eddf25so6263931a12.3
        for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 01:34:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796031251; x=1796636051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yubjUdLOAnwdmV61T2shqD6JhRlcZKnvENY68gG8MI0=;
        b=BvrdIeuVLzjWM6pFE52v1m16wA4Mo2gkZEP+ygvcHGYy0X9SwqLe3h2xe2ZOp0bRwI
         yRAP2hoL+P32K9eAyd50Mh659BLcFZ0sadVxHa/iGK0ZJ8lxos1huY08CvzZCgJRoStB
         LLcQx9iTRiHl3Z43qpE06/Kt34KRwZvJ0Ix+TIMxV49vhB+rpd61OiChWZXJ2Vw4o6pm
         4wLaN59Rn5riOEDe7x4L/bmylFJtzazUXmXaT/llOApqtFj4FrWBgkncYcHW4hGhSd3G
         Gzrln9omMcWWI3D8VFhrlQAiymYbz3kNqWP28QXI2LuvpEiTyd5IP7z4xkFe7IU8VJgw
         oZaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031251; x=1796636051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yubjUdLOAnwdmV61T2shqD6JhRlcZKnvENY68gG8MI0=;
        b=SjbIib6fcBInYnJyqCECZCgtui3zbDbU4yhV8RM/RhgzkMIhEzpycuD+OOp0grAVq6
         Wskg353jGqrnkqBDrmz2sMWIksxtm57jD0NnWuZQgjTR7jnqIzPA3TOaOfcMuF1+8J11
         eaGHrVJjNXhbB7Bl/8SK7AuRIUMnqru0puEZQkiygpprGS1C5WBBhhHd62d9pkNqhjN9
         BRFznReJJnqVz3acmmqfuD8OMCdvT8UnCB9SdT7sSRx3ygdKukFM/zTr8q+i1kfe8TPf
         iBkO399EmD6JYSBzmokgkJCezpIpMwZjoUsaDgwls0+tk8Plvq0OKdUA+4umRYjAV0nr
         XX9g==
X-Forwarded-Encrypted: i=1; AL+hErFB+0td1QNmWjS5pu7awOnoE3bZDG8KETN/G0t6qXPM2E4bWza7WOh5wOdjrN2f+BVbpg2wXVVw6VeCmJGI@vger.kernel.org
X-Gm-Message-State: APuU4Z+q3yGyuSlAz2tH7IX7gydof8qvtlZmZeKar9KtGlgeiFRGPJKj
	CGkt1RSfKWc3hTIV+hj2RQGqT1lki4zFOWA6qQvWuJgvmFxPyrhQD7So
X-Gm-Gg: AZFdTZcrQhWG6+OUty25H3uO9adv5PfHRLZB6pjRf5wBy3sMEP81+xPPtkavgRHBWQF
	yRaPGOoBKnbCbX0X7XYBqOCuRqC3+yWHLLvXCiIkBR/MRZEv3OLMoitkAdC2jar1S3svx3rugJa
	UhUx7R4xDik4MG6SYfNt+81usGlOh5Suj7Zpd7yJQLRfuO9Wl0BtV6SrE/OP9q4W/7RPCKaOt5A
	92i4TOoBqQ3coCk6RarknvkSzVeSugtTBhDGPGSZZuZdQIBsgF+Xn9L0ntFYdm44xYv/SuBfUNZ
	p2Vzjh0AUaGgRSOGsrxsergQiowJT7plq/FrTe7z1/hR/TYYO60BXBP88I0XSMk7Vb0u4H7+X3O
	GoYDN0oj4hxjbGPL6P8GpIE1UTozs7MnPm6kWSoyvm276Sc8lWr9SdXi1QhF2Y68ydi/+z0a2P4
	Ej/Oc3B24swgz9MY7C3lShns+bK1SfVyjvbfgcImtf8nE4AoiYOq9PHEPQ/oXPWvatXC7Oyd+6N
	AhWuXNO0VQ2E01DAR9SZf1Yms6yu4n/cKhrMJr/UcFkI+AMcyWTiZ2xzz3mEcd5ZoTyI0DKCxIV
	d/+vdWsOzyzP/Wt6YmcPETtH/Tq4RDV8tuzyOsc49JoMfwxV/EdM9hMu/crOXTb1cze2ysxePD8
	i+mtPO2Y=
X-Received: by 2002:a17:90b:4a4f:b0:3ab:1e1c:837f with SMTP id 98e67ed59e1d1-3b41c93542dmr33519285a91.47.1796031250465;
        Mon, 30 Nov 2026 01:34:10 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-254-86.dynamic-ip.hinet.net. [36.226.254.86])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40578dca0sm54953442a91.2.2026.11.30.01.34.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:34:09 -0800 (PST)
From: Lin Tzu Yang <rongh7426@gmail.com>
To: Haruka Amakawa <macchacat@pm.me>
Cc: Breno Leitao <leitao@debian.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Slawomir Stepien <sst@poczta.fm>,
	William Chuang <founder@logarcheon.com>,
	linux-fsdevel@vger.kernel.org,
	linux-usb@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC v3] configfs: don't lock the root inode in configfs_depend_item_unlocked()
Date: Mon, 30 Nov 2026 17:34:05 +0800
Message-ID: <20261130093405.837082-1-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
In-Reply-To: <20261129-configfs-depend-root-lock-v3-1-82417fbbaba0@pm.me>
References: <20261129-configfs-depend-root-lock-v3-1-82417fbbaba0@pm.me>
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

On Sun, Nov 29, 2026 at 09:56:21PM +0900, Haruka Amakawa wrote:
> - Not tested: a depend racing with configfs_register_subsystem() or
>   configfs_unregister_subsystem() of the target subsystem.

I ran the same tests on arm64 (QEMU/KVM on a Raspberry Pi 5,
PROVE_LOCKING + KASAN, hung task timeout 30s), configfs-next
2e0fad9d2eae with and without this patch.

Without the patch, the tpgt_1 mkdir/rmdir loop against the rename()
loop stops after the first mkdir. lockdep says nothing, and after 30s
the hung task detector reports both tasks, one in
configfs_depend_item_unlocked() and one in lock_two_directories().

With the patch, 60 seconds gives 2468 mkdirs and 4414 rename() calls,
and there are no lockdep, hung task, KASAN or WARNING reports.
rmdir of functions/tcm.usb0 still returns -EBUSY while tpgt_1 exists
and works after it is removed. The configfs selftest passes 25/25,
and the syzbot reproducer for 8c0a48f6c8357c9da819 runs with no
lockdep report.

I did not test the register/unregister race either.

Tested-by: Lin Tzu Yang <rongh7426@gmail.com>
