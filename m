Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991429;
	b=NYO3R/YfyN6f1IZ3EZuFtfbWNvdyNZDOTxZJALXBNJ0vyr9VYWsk/P3bSybTHthdSoED
	 nlGK8Dn5mKmCXxwiv+GVtKhFPpUoxTKt1t59subHysRWbMFvMhW8yf8lw4kGVJtmoSBrs
	 5dqHJSGgmE1Y5ic3057GrleswIcqFD+OqSpGHHSC2oxw1sEQyPBjPx/Dms07DB2vIcuwx
	 QKGlpAnnx6ffsMz3EXTpAEpAYWRBb+C1fPG6y5zYM7g2ZkvWa+uUdjgAB87Xu+NU/Hlv+
	 HAHjYzDQjGrDZ5m3RLZHqRO3bG/CnBfL6UfHsfs9FDVOtN8R/H/XGZyFYZavKhy5dIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991429;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date;
	bh=ahtX4RiXkL2tIjMENa50EFjLigpg/er89cKtAlR43dY=;
	b=mOGjMiXOYd9oqlXI2hR6IJ7x4lO7JhFreIr3m+muM/DekezcVySVuPC17HQFBqobdsyr
	 kiKhvmqPn3rtmQQxB8+tbiSXQ7fW94AclSCll1b7QTxt+BPYdpoKkWxeO2MOQUWGOokOQ
	 kWmpbsy6kRCeytsjj9im2PZ9TpnU6P2GQtBx7mLvnQwyIvTP8RxWm70Lz67YzimD6FYc4
	 zH2YmZhF4R1mY12mMKDfUWNcMz+snWX8XP85plwFEVVtLfqoEnNRPDekzzBkhOVkQptsW
	 yIQS30g/kx6uDKMrYpFT9B+akZ6TFQGVDW3xFOyg1l1+z2lapZxMI0Vf9+Gd5eI7rAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=VsBP9Zy4;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B23A606A681;
	Wed, 23 Dec 2026 02:03:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B23A606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=VsBP9Zy4
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 820ECC9341; Wed, 23 Dec 2026 11:03:47 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1797991427;
	bh=x8K2FlLyMMT84x3P6ZhRl98/97jaAAlk/xW6MjtR4P8=;
	h=From:To:Cc:Subject:Date:From;
	b=VsBP9Zy4zRfwBEkWC63eXsbI9N7QC4k75ZuKbCcnLsR/raAJrOA5ExrrlNIIqfcWe
	 JE2ghVHcEgnrPLSaRDcLneHHz6jEabwiMV6Foe09F/8JKkkowodQV5RxAiv6Joir72
	 gkb3rr9Y5Z4CpEKtccU0LE5XmGN7wJ6A7uEt1QfZEObBu2dZNpD9vG5y5AgdgMem+6
	 zl6KaOMEcnQ5xzfPJpVCAvcF7TPOB3qHak5h6av8rSLeyr60TauQkLN/kvxLhBJf14
	 ke/hCzZqBpNd1O5WiBRpbDwEdBpKHPkiWO1XE4Zs2yNq91e8ohAkyoX+T9UkC/0n49
	 5S2PSrWnINsyg==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Richard Varone <rich.varone271@gmail.com>,
    ntfs3@lists.linux.dev,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH v2 0/2] fs/ntfs3: drop the mapping pairs when a file loses all its clusters
Message-ID: <20261223-ntfs3-03-0-v2@snowrabbit.org>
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
Content-Transfer-Encoding: 7bit
Date: Wed, 23 Dec 2026 11:03:47 +0900 (JST)

v1 cut a non-resident attribute down to the mapping pairs at run_off
without looking at where run_off points.  Thanks to the sashiko review
for asking about a run_off inside the header.  On a crafted volume
whose $DATA has run_off 0x0e, truncating the file to zero cut the
attribute to 16 bytes, and the file could not be opened afterwards.

1/2 is new and makes mi_enum_attr() refuse such an attribute, which
also covers the older paths that pack runs at run_off.

The code of 2/2 is the same as in v1.  Its message now mentions the
hang on Windows 11 that Richard Varone found, and has his Tested-by,
which was given for v1.  He suggested Cc: stable because of the hang.
I added it to 1/2 as well, so that the two stay together.

v1: https://lore.kernel.org/r/20261125-ntfs3-03-v1@snowrabbit.org

Showta Ishizaki (2):
  fs/ntfs3: reject mapping pairs that start inside the attribute header
  fs/ntfs3: drop the mapping pairs when a file loses all its clusters

 fs/ntfs3/attrib.c | 15 +++++++++++++++
 fs/ntfs3/record.c |  8 ++++++++
 2 files changed, 23 insertions(+)


base-commit: 6ad211033e3e31dbbc8c6c1b8a0949adc7ddf2e9
-- 
2.54.0 (Apple Git-157)

