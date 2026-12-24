Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108431;
	b=2R844EkFHvfk4BZfRtSg18AVhzRzfO53Ub+wyt9rvFfq/1LigCXUQvi2fp5SJsY86YhL
	 w03ie7KSpmsYEmaAvMdqol9h73PkO+sZTXXjx6a+AsCLx0q9BayhDGghzCPejsHxTi7AU
	 1/x6XekjUxWpXrTEdjbnVzZHaJU4Y7bpfwgTpKBuXbrZRXpnQkkn7Ta86/ZUyE9UfpBcx
	 vq9U+VFo7QEBYpy22EYiMFe17coL7Y4BxDWtw9Nb+mtmarftvQxD9eB5qBm9Phh5RFQP3
	 ks+L+lhDuxnXDRHq0iGJ69w3am85vXnuKJDIYKS31b/D8DMOPZF2Oaa2wPwhm/QY1ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=iEQTbUnVUZnc6gTzSzqLBI41eqjHxNWV0gkpzt05Yy0=;
	b=Sgf/lPIsPwoxFLxkrqp9Qak5+AbFE9P1QJ1pbEqPsSbE8JIQTXPAeu1pALGVqUbtDyGo
	 mrgqpH0zTDbz8zUvnp++OIaxMJwtKiAOmxtw9zjd7lmG2yelhnt4wZjicDxyeBpsGNonu
	 TrBofsz5cdQ/DRsNQYDgJqvgmRbd6lQZq2drkhgha8RPrs5V7iWBUUuLAQWisgMY9uKqj
	 HOYTW2SGpfHreRSbf4yIaFo2xlBq/pG0Ip5ZPO4jDYFZp/ErGZNWim45t6ifq4RCnwHS1
	 /oS5yGao1d97eMftmXGhv9y+gf+fCR9Byt2VEFGaWt9RPVKxptDWbg2hxaLldXBSuPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gfOnC5Yi;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84FCC606A324
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 10:33:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84FCC606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gfOnC5Yi
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a2761c69fbso4900579c88.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 02:33:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798108430; x=1798713230; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iEQTbUnVUZnc6gTzSzqLBI41eqjHxNWV0gkpzt05Yy0=;
        b=gfOnC5YiSP3p7nrkElk00kBtddFtNMJqLvZ9zfT3ur7RK1TatxRJ0txNZxjg6fjdLd
         qVtNGALWtFoxlSHqGaY/dlGjZhVNbr0MUKvCa5BCWkoTa4VGv/KM3QNnQdM6/+k8WTQM
         F5V4l4oYP1nVpTrVvOGwVsiz2nXdFOUviy0lZsqpZxTMO43hFqaqr9/W7oKahg0pc+jk
         W9lad8cySzOFJeKU/AZdYYi1JnmVPXTnZZ2BjicnI7xNPjR4FJvqRdakAvwGkt09Vp3u
         b5Af57QisdzL4NWXrGJxgnfWkzcxSajWoSouNd15exenoeIN2hWcE/ddzdbqCJORBwEy
         Plpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108430; x=1798713230;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iEQTbUnVUZnc6gTzSzqLBI41eqjHxNWV0gkpzt05Yy0=;
        b=RAtDF8byg8UCLi6EHkhGgRkwjBtWl8GexZwBZ79gVDjhTfFkX1ZqFtTl5rvTBZ/KLh
         tfr0EKUoohv/tXoDnWX/OG0YU7EiXGWJDcqmCThcq8IFQMtdfEyKYnfMCYZkx2wmgKdT
         q5umIsufwvKDSHs52zZB3LSHd2jFZjbjf+SN477thZn9WbTf+BNQV0oPHYzuqEOtXvsu
         xYVEhPjUZOHk6dzpD2Xc7QUn0WeldiekA1zt5GgynMXi38bO+8QO/cUuL/hw9y2gaFfr
         eDXHtl0ow1Y1mz6Mvq/KQJHR2eH9KyTYfbmnMCgdvyyrafKbvWhf5iS9JC/cPZeB9uyu
         z8aA==
X-Forwarded-Encrypted: i=1; AL+hErH8vlPSs92vkh6l8uq3bTXk3Iag4wB5/w4ucKKL4KRJ4WnQnVZhpbH0PUitevE+h2dkdAO5p0k2QhaPCSC7@vger.kernel.org
X-Gm-Message-State: AB4q+uEFmKflmhklQcoCb6jtktpKGBEllg3QxNYLcjqru3r7D429S6bp
	x9YolwGhBmuMcznwdSxyAcUZNm0dzNwb6P/y86Avk2WbPjHvuUOdC/ro
X-Gm-Gg: AZFdTZcQOP/WQHbtb410GtizlSkERxCW56/at9qUFLmpT/sd0tcLr3mkf12mcYWoQmk
	k4DNvr1sXj1LcRaeMuErek1Yy/hvNz3w2+ZHp1GnzbtMGHCEuo2V2Ep0Q4yMEedRs0LBTggYf+4
	NEvYxScVLSNtwlAsOyfGVjBmvF0KSlWQ/dpnqCNIvEnSyaS75ZKGAn45UfnM6AHjmgT10PoSkj9
	fnXdlyQAm7xLbdQib+k1ZwnHHuZZ4MOmO6XKghVt9wvU429xuuKjLT1k/2l3dNSMJHMDAKDRqhY
	ZCKjIC6XssJR6jk7IbpRHfzZVn4+yY88h3eljs+9GBn7wIed+3+kzFEUqyvj7fJBHYzgzPNOb+G
	vF4c8LjSgDIzbCp4/kteI9peNi7J1+npD9PTbT/k+lgIKgK1qcEyicgMMIyRUqOKQp89kwo+lz2
	oXNMGo6jzoW4xQpGwgrHRWCqeYZJRrUxT9uXUT53CvGUqZ1OzZpox96av5h3+R/fdnVBGaocL9+
	R9u6uv+2YvRDTg3NLv58XoNTolDTP4gbrabhf3OZUtEYtHUEWUi8aHwTwGdFl9/iDpEPJvb1IV3
	owJ8Agoy0WuakSmWY86su+nBLxxNC0cjhuGXxGsH94/8V0V7SCAdFIPDFXpbMjU2as4eW3hMYPA
	U6a1fMLHvliroJCLZyPQx1N6DAS87CHrMeUdO
X-Received: by 2002:a05:701a:cc01:10b0:1b7:7f2d:b84f with SMTP id a92af1059eb24-1c9b6883c9dmr8925885c88.8.1798108430235;
        Thu, 24 Dec 2026 02:33:50 -0800 (PST)
Received: from U-209MVH74-1929.local ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm52221932c88.10.2026.12.24.02.33.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:33:50 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Baolin Liu <liubaolin12138@163.com>
Cc: Baolin Liu <liubaolin@kylinos.cn>, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>, ntfs@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] ntfs: validate index END entries and node VCNs
In-Reply-To: <086d5c79-3d5f-4558-b25c-9899d7ff77e9@163.com>
References: <20261223175905.94064-1-zhuruofan.zrf@alibaba-inc.com>
 <086d5c79-3d5f-4558-b25c-9899d7ff77e9@163.com>
Date: Thu, 24 Dec 2026 18:33:47 +0800
Message-ID: <179810842743.68832.3239460806290244682@alibaba-inc.com>
Content-Type: text/plain; charset="utf-8"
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

Hi Baolin,

Thanks for the careful review and KASAN testing.

I completely agree: checking INDEX_ENTRY_NODE against the index header's
INDEX_NODE flag for every entry in ntfs_index_entries_inconsistent()
covers both separator entries and INDEX_ENTRY_END entries (as well as
unexpected node entries in leaf blocks), rejecting malformed blocks at
read time before paths such as ntfs_ib_cut_tail(), ntfs_ih_reparent_end(),
or ntfs_index_rm_node() ever see them.

I audited the callers and length/VCN invariants when dropping
ntfs_ie_vcn_check():

- Checking the node flag before ntfs_index_entry_vcn_inconsistent() and
  ntfs_ie_end() guarantees that every entry in an INDEX_NODE/LARGE_INDEX
  block or root has INDEX_ENTRY_NODE, ie->length >=
  sizeof(struct index_entry_header) + sizeof(s64), and a valid
  non-negative VCN that does not overflow when shifted.
- Since ntfs_index_rm() only enters ntfs_index_rm_node() for an entry
  with INDEX_ENTRY_NODE, and every ancestor block on the descent path was
  validated as an internal node when read, ntfs_ie_vcn_check() and its
  three call sites are redundant and can be cleanly removed.
- While checking separator bounds (matching fs/ntfs3's index_hdr_check()),
  I also noticed ntfs_index_entry_inconsistent() compared key and
  view-index data bounds against the full ie->length without reserving the
  trailing sizeof(s64) VCN when INDEX_ENTRY_NODE is set.  Without that, a
  separator entry's key or data could still overlap its trailing VCN, and
  ntfs_ie_dup_novcn() in ntfs_ih_takeout() could shrink the entry by 8
  bytes below its key/data length.  v3 reserves sizeof(s64) there as well.

I have posted [PATCH v3] with these changes.

Thanks,
Ruofan
