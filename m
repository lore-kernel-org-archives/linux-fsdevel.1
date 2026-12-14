Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258952;
	b=KPi4rvYcVtgOX+O2E5camtli3U0cjDcIoeTw2HF2kohtrWe1ou5EaMhNifiEqiY5nR4n
	 3OgNDfLrwEHU7gHg4juq4GwPrUk7y4mef4R83YUnSVn4MS7BYjJlCq7dpoduVlaRpB7pt
	 gp/jQ3lfEFlcG1lE1fkeTm7Qkennpu5cCNlo1mu7NRoPe0nG5FekfKmJ4D/nDlUepuJto
	 UVHcASDaEt7Z5YzkS+4xcNcW3nLSjgQETvEqcp21Sotp2HCbGBaEIl0fq4Vd7lwPuG7Zy
	 AfEoiyeyxhhsLml05fXxdaNnES/eiVsJsOzw96xYyJBUwmyLpe0zSXIfiVWPjSFw7eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258952;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:Date;
	bh=HkCc2BaXm1bkQxCnCeQoBwpH50BXlMqGNwGFjLwb6RA=;
	b=Qfp4TDDHLpsvRYu04v4QSX8ACp4zPDiK4kRWBB7clO+SSnnjcIbhpPjoIPqX2TydBZ+J
	 rRKgyJlojWOxOEEdRMTW4eMiKGg64Z8+aqD3QS+Ajb8+RyPcuNZtM8+nrepwDQag9IfpB
	 twfmBTxO9UZAItMCN4T9uewy1+qgfkFnbbuB7k+5Q2pmyutbvURdMtCej7YO8aAC3X9qv
	 /6Gi7bO/IO3Rr1OrUeNjeNRxHmubd5QWPKFQEw2DGyjtGyDEcpbvjtEIM2c2YVDyOIZdC
	 1jNjQpYL1/JG0iZN/WZYMq9tiSfSaiE8ikg+Qn2lzhat1MiI22RG54bQ4O8KdAAM31A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AB064606A32E;
	Mon, 14 Dec 2026 14:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB064606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 76D6DC92FA; Mon, 14 Dec 2026 23:35:44 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
    ntfs3@lists.linux.dev,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    stable@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH] fs/ntfs3: preserve colons in symlink targets
Message-ID: <20261214-ntfs3-colon-tested-1@snowrabbit.org>
In-Reply-To: <20261029203457.59990-1-dennylin0707@gmail.com>
References: <20261029203457.59990-1-dennylin0707@gmail.com>
Date: Mon, 14 Dec 2026 23:35:44 +0900 (JST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list

I ran into the same thing and tried this patch, together with
"fs/ntfs3: preserve colons in volume labels", on 7.4-rc4 and on the
ntfs3 master of that week, and again today on 7.4-rc7 and the current
ntfs3 master (6ad211033e3e) with a symlink series of mine on top.
Both still apply, with offsets.

I made 43 symlinks with a ':' at different places in the target, some
of them long or not ASCII.  Without the patches 34 of them read back
cut short at the first ':'.  With them all 43 read back as written,
with the default options, iocharset=utf8 and nocase, and again after
a remount.  The same goes for iso8859-1, where three more targets
carry Latin-1 bytes.  A link to file:stream opens the
stream rather than the file.  Creating, reading, listing and removing
streams gave the same results as before.  The kernels had KASAN on and
nothing was reported.

Tested-by: Showta Ishizaki <zakinko@snowrabbit.org>
