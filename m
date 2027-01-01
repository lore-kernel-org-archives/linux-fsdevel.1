Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810248;
	b=4q56tM1a0zI5jfa3hWKM+3VWKHTbbwFWie9dSmPm3WCwbJkAoVABiH1Wy9sNGlDlBFV/
	 lAGmQlXbOVscbYjxSKhgHLUa4I+YsGZMEX/PKtggY6SDPbirSUHlvY9vxgsV2bPpMu9fw
	 zqNz2R2tCwt4w9sCBxaSbifxNQnRYa7CkkfaqQXt7HO4zxYC8jLihcuUbF6zZzokn++Ef
	 fpzrqd/OddL5JEZrKj1cr1be7ScemnG+kgic3T6dz5KcLHbV4pb3VQZW0UBdLOdWCT75Q
	 l9tYAKINeyF/ca7TFSFtsItgR+Y1pTGWcPXNZGDMNh94t7cFXn0JL4n18N6pgF0YgiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UWSqWDYC3V5lPE509adqXSL7FEIHTpGNoyNruHMs8pg=;
	b=rq4qUTdp6Ukbepb+CNk4Cjji0dOaZvrVsCfn+jTGhgbMeL5BHK88oXK8w4qKKlp/GyAZ
	 vMg+IHPW0DPOBM8vBra2cAJJqPTeOS0nhzJYJ4Wax8Fl/E3lJpbFl/AxvLflN993+suQ2
	 7aSQnCNv2GdsUT+v2q+UC/AYVqvbsgJQb+3UFUDmr8oSKDaYtEedz7RFAaWiNXzFZPr3h
	 IiSRrXfTFyAZ92uMKdTH3s9f6IZaVkouJ0m+8lkQ23Sg952oDxOwg3fw2K/XFsM9dpEfD
	 nmNdkUMUmE3GFk4oAACN/KillaQ30MJNgJnBImokYaV81bUJCQzdnDrtQoL9FPfa3Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NKzuUHJH;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76539606A31F
	for <linux-fsdevel@vger.kernel.org>; Fri,  1 Jan 2027 13:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76539606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NKzuUHJH
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f71330bc20so74849945ad.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 01 Jan 2027 05:30:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810248; x=1799415048; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UWSqWDYC3V5lPE509adqXSL7FEIHTpGNoyNruHMs8pg=;
        b=NKzuUHJH7NTtIvfACgwXmGfrBWB+cM5xRZTcBhlfOuVi4Ia2SXLVRiVoXcKaNvMe34
         1VM9iG45Pzux8CzDCZkM1+Gm9bTbT0fLms59wS9kMux3fKwlT1MBCEri7yet75p7Csj3
         Ro3ylfLX1/ac9vQgknyvIpCoHR1lq0ARj93oye0IgvxbndPd3GHmJISFC++2fiIpJjMM
         feZp8lmU/8BPJCDayHfVGNu6kfmiYNyQp4IEXniZYQloGeCdwdfBA/PpbqjtzvIB8lal
         MtOniiYq8tLhRkJXRAKTwhNn8mKMa6qX2/mRFZuCFx/vcKJ9XXcc8LRTdLTbXtWN9Tqw
         BiHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810248; x=1799415048;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UWSqWDYC3V5lPE509adqXSL7FEIHTpGNoyNruHMs8pg=;
        b=e4HKuRT4jJgf4yLikRKbf/T05r3TJCz9H6AsHbQ+VfnBUAu/rlTC1ogyqpmPFzTnlh
         s9WvYZOW1Cr0wBwa5SGkGTVKLimO78kH6q7j+RzIkgiIUK8cYx9EZicfzSrzExpirWzo
         cF5zdR7F+Q7DMTLtSEg29PLdfrDXJHK50COmb1RT4R6DBdkIZTN5lQD2dtaWuknMv3dP
         1c0qRV1b2laEU993VCyYv2pE7ijE9hkEfb+daIkQkkxTPgTYJ2NlzJ7wjvfsSWdSQZ1W
         DAK9WznBCca0h+633nsGJKFOSS36734ZRiRl4odQlVPilRP9S0Yx9K7MAZ9jPQ2J85/U
         4fzQ==
X-Forwarded-Encrypted: i=1; AL+hErFA5JSC+wKvL9rULsVkO0z96SFHCHE20HuKvthdkMbXoykPT+c08Hux+3//kUiDRKGPDeeeyy054iuSPRMN@vger.kernel.org
X-Gm-Message-State: AB4q+uF1j9DSTZ8KqmcOUIm3oM2g/QEkUaKeimi0vw/HiFNFOoL+JIyK
	zvOZMcgY7FI5TLxdC2uj9tD2TclwPDAkDroEK3jYRNMUF0H31sHeFh2M
X-Gm-Gg: AZFdTZdjOl4VGDnrN8kikBNMipDaR489EZAj4sTgBKJaOcaB6b5HyxZch4/MAGJG7WZ
	4rmWdYzNhjP0pOsMfNBPb0PD6dJAvYE9p0uTHHgcU2uIABDGo2uNUS/RZhAYVEZC9xa29SRVuXp
	sBkBcIlS9KfxWoRYPHgCfCo+6DyL1ud8TNEfnEXxsjJvuW9qKMJSZ2+T8/V7filTULzvvRMwt+x
	G6El0mbHgUggf5qnnhsDYKKzSD//sotVBqN/pd2DOvSCiOp7wKrfrdbJmR/6mtDMCxGZHyEwCZ9
	LOGw4gKMCcB00xDAOD4nA++qRuA9fLBB09YnCYiBEySUDWVPqNbyN32lNMwLu8z0HWfkLo6HeYt
	yd7x//npdj+q7XqrG9Ofk+2GvvzB//vVgBZ3NZfbPN9mJfCh50RAHjTj+cxy+U7s126zASbDELZ
	gJmKiNyIOj5TqejZxKC25AadU5wFmEZZZEcXNIIRZQjUnnFUrPqpczMq5LAoeJ9hq0dJCAy7afl
	8+Gnmqv6nuSOwMZdXLWZ6M5LeFINyo8vbTEsRBgwPhS+TOCDLm5CoIU9rESujgk/n9t9q2Sjzf5
	ICVexIF/aA32e1dBw4OMYiOgoH9/YHYDu6u2l7vCjpARTGr8cUySBHy9cmql
X-Received: by 2002:a17:902:ce92:b0:2f5:2098:9994 with SMTP id d9443c01a7336-2f77233b18dmr299560865ad.24.1798810247725;
        Fri, 01 Jan 2027 05:30:47 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59abee659sm266632765ad.46.2027.01.01.05.30.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:30:46 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	linux-fsdevel@vger.kernel.org,
	kristinc@nvidia.com,
	newtonl@nvidia.com,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH] writeback: fix use-after-free in bdi_split_work_to_wbs()
Date: Fri,  1 Jan 2027 13:30:22 +0000
Message-ID: <20270101133022.747453-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231091854.16108-1-icheng@nvidia.com>
References: <20261231091854.16108-1-icheng@nvidia.com>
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

On Thu, Dec 31, 2026 at 05:18:54PM +0800, Richard Cheng wrote:
> Check WB_registered bit to make sure whether it's safe to perform the
> iteration, wb_shutdown() clears the bit before unlinking wb.

Reproduced and fixed. Tested on arm64 QEMU with KASAN, on a79543c10b20,
with your reproducer (4 CPUs, 1.5G):

                              before     after
  runs                        4          3
  race window reached (HIT)   4          3
  KASAN slab-use-after-free   4          0
  oops                        3          0

The posted repro.c has no #include lines, so it does not build as is. I
added them and pointed repro.sh at my binary, nothing else.

I also checked that the new test does not cut the fallback short when
the bdi stays registered. With six cgroup wbs dirtied and failslab on
syncfs(), eight allocations failed in bdi_split_work_to_wbs() and the
data was written back as without the patch. 200 rounds of cgroup
create/remove against syncfs() with injection gave no splats.

The early exit looks right to me: a non-root wb pinned in last_wb cannot
reach cgwb_release_workfn(), so WB_registered can only be clear there
when the whole bdi is being unregistered.

One non-blocking suggestion: as this is a use-after-free, a Cc: stable
tag may be worth adding.

Not covered: other architectures, a real hot unplug, and filesystems
other than ext2.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>

Thanks,
Vineet
