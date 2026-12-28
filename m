Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439420;
	b=P7n4EvPb0JGpfwH0CT84qDZDKUE3C0k8h8Z+vmn4M3o3Zf3tKKCjCbTYO0G+mahOQfJd
	 HzGisfYEzJxgnGe1Hr7aMnM7eNQExsjgij1z3ORfJXqJci0noPAUO/6CI8GcPp1BMJNAZ
	 G2bymS6aDn7bdvRrnLx7YGtqInmql5+wasblnGBKvUUGiuCx5XBzw3FQdThhkt90iVajm
	 fwgQg0hflixNfN3wEIFoHUo813eZ0S4f1pxLj/zWx6W/rpabajbQrWEVnQuov1WSnYp/Q
	 T4n6WuionMH16f6zKGE/Nv/AqpyvOjibkbuou/w5W0DmxoXd8zx0UVcSLAXCZYFZycw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oH3biAPCyjkQ/T5r17mCA417muDX9CDrVXOkDyqtnUA=;
	b=nr2d3oPMkYZrVtohKXPuJZ+b4frZZqxfGL3wc2P27Ezdyq6i1R5YD1BF5AhG1oHU37A3
	 Txiw/HMJ+qXlPvnmcVmZqHAhsST+qjfYYT2VEUqECU/qDAFRtrxNQVXd6mv1IBlN7x1Ei
	 f3WuqT19BQRBdYClYGtzapG7qI8aFI3ggRFaC6npy7GnLPhm82nu34i0bIXSInRdke6rD
	 nMVVfYOeG7bp/DXA9ySP2aKBkO3q3iMJkSpvDj01SqGayzm3q4iOlnXB3rd5IUPNe428B
	 5cLq5HDF2ODcyXo2Ki2zGvLR3GQrigUrHHKIhaaXCKhqMtNviDnTkqWC378EgkKQmew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u06gAQbW;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5AF360A261B
	for <linux-fsdevel@vger.kernel.org>; Mon, 28 Dec 2026 06:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5AF360A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u06gAQbW
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bc3322c126so725947a91.2
        for <linux-fsdevel@vger.kernel.org>; Sun, 27 Dec 2026 22:30:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798439419; x=1799044219; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oH3biAPCyjkQ/T5r17mCA417muDX9CDrVXOkDyqtnUA=;
        b=u06gAQbWsM+XtCH63/dgqeTWTAYw/b4nh4PLfOiBjoWqkL2aNmsBQ6dpGergGf12Qa
         VinAV0TnWaHO+I2evxmoEx9tJVcOjHQgeSZMZ/SrLqktfJVZTrudqYOXZqgW69HY4VmF
         xgvENV4RW3LXD3aV4ba0vS0u4FZsp6FhWyGLZURGgGaazEamLftSCBQ+ttDQJT1srUq5
         5esCPwlYm1uDyogqpEEUm+vvJTM1WNn9SqUxP60Nc64aMOvjKuooVpWeoQmB+ypXPVIB
         EakFo4bJ9Hb8czs+aswmZ4OcwC7ldEbFClFRxZ7WXLRtDJnVujWf4GJjCgMbQxd8QERj
         6yUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798439419; x=1799044219;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oH3biAPCyjkQ/T5r17mCA417muDX9CDrVXOkDyqtnUA=;
        b=WJEnJan5KsA90FHU46b5+6m+QYDIqmeyrnsSDR4CbcgaOszqgZwSOtuxJlgjDnV+x6
         doGhy5KcU1iTd4bM1UHGEbcanjqdkBgTB1w8wkUje/jjTfW4QBhGYx95dOsZuTYtB+0p
         yO6VX7UojxQdugGU1wNoysvZyRRtELAjXm/sfM1r1Mj5x8/VpcG3IOo6ykFJdKU77CYr
         NjBUQgeSXpQ5XpCpzCvdqIMYXUDN3zMKzPPO6ny0wzrevNRZniquA5rEW4IPiHRSXO2M
         JO8eO7KwfWqJUMfVaz7HEgY8SxrABVR4n5eXHmwS17Ag7kUiEhsZb2Q55FtPswJsofhP
         J7+A==
X-Forwarded-Encrypted: i=1; AL+hErHXUbaMWgwcQWVoAGuSjZQHgVjv1+YF8r6odcFwNWVCSfkjhmnrnhOOQJZGS8y8cThpltz7iLLfVnbj7iNg@vger.kernel.org
X-Gm-Message-State: AB4q+uEpGgfqch4monkDai2U9RexCOqUZWYBxdFTiT+aZbG3jlLh7Iim
	+rOuELXraJsTBJ0SWm/4ZBi3+gck5nKebF5FIer3C7myMaHWdMpDul4=
X-Gm-Gg: AZFdTZdr772dORImwpik3UJ3hJoIlZn91W3jGSE35zyyw3Gq2t9uCirNJv9E+JJ8oAt
	O0QxDajFn7JszxfUobKkXCOitiy9ubeyh0+qB1k0+K4DrOT9KQsw/zNe6QFk3sk3HL9/4f0my1P
	u8Dp3Iq3uSedrlGzNdPwYlF2BBOeBPr+2ITgCmx64TLhlVDzr0f1t8wxxB4Vy6aeDpoy5SKiHp3
	nMTzHbYPK1/irdyyz24XRqxYq8WzmuBUkQX9soOR3+/zlEJzLgk8A/C5cvpgM5Tv0hDtlZzDjGu
	htzaHSE3dluljxsE8doeHsiGVYVx36ndkXKqVo7NhbKl75NSHuyNXqfKmU6wvymNgvSOx2WNC7A
	dJPERyooe88ENCRRlvVZjPtJ3ur6b6nt1TE3eY7Y0repJj9e9aGYYR1KYC8PYEyl64CyrctXxpX
	Ce6rmPAVWrfokOIEmlHoL8p4YmPpBKYOsHG2YHAs5BrCcIxjtAm4D17y4TG4ceGaayLF3Ov8CEE
	V8m75IDFPua+xcw7CJlOn8j4k6kFRwoJris5J3BO5/1g41I+uMkGVpm264wyEr/Lby8oWQ9dLE0
	OVNNJUw+hazSovKi/eFbAEzoP19aLfVAAvGMuOk0YAxQ9NGLmBB58Z74jcBNnDyoZeoowFJcabC
	H5l7/M3EtSAEA
X-Received: by 2002:a17:90b:51c3:b0:3bb:9904:9a5a with SMTP id 98e67ed59e1d1-3bbbaf8ed88mr14547474a91.4.1798439418998;
        Sun, 27 Dec 2026 22:30:18 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb79f00fd9sm40459746a91.14.2026.12.27.22.30.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:30:18 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: akpm@linux-foundation.org
Cc: willy@infradead.org,
	nickolai@csail.mit.edu,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xarray: clear the parent slot before freeing the node
Date: Mon, 28 Dec 2026 15:30:13 +0900
Message-ID: <20261228063013.1878730-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228060024.1838944-1-malhyuk97@gmail.com>
References: <20261228060024.1838944-1-malhyuk97@gmail.com>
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

Hi Andrew,

Thank you for writing the test and for the detailed testing on 2/2.

I read the test in 1/2 and ran it on a79543c10b20 (gcc, with the ASAN
and UBSAN flags of the suite). I added one printf for the counter:

  without the fix:     2 linked frees, check_free_unlinked() fails
  leaf half only:      1, fails
  root half only:      1, fails
  with the fix:        0, all tests pass (SHIFT=3 and SHIFT=6)

For 1/2 and 2/2:

Tested-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>

Thanks,
JongHyuk
