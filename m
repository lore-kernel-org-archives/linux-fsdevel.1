Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116982;
	b=CABbm1GAvMupZpSLexqzwt5tXlBpnf0ez9pW10zyF0w8S0z0YjSc+QRZnPuVLsckcauv
	 3IdzkwmZ0xY+mgxlrfhcwfR8xHoaivwmjC9WjA/NHLbOzgcCsJE/OHE2TfbE2MfYcIV56
	 4wQ5/jYUF1t169rSAYXpnl0JXe6AksgT5GdFh/qgUHtwkG3JyS9obGd0cRQAb9etmery9
	 DUuQptLfKywEoM9yj++iqacULhI5C9wyx+w2iHQsdBc7tndeuOt95o9xbb7AUEDGIvhsl
	 TMq+j8RWU6hn0VeOp+4z7W35XwZjaEmpUa4BtORnBn96JQ/cr5KTN01ELkaYWWZK2eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116982;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SVCSeV8NGkJMvexEmJyq7g7PdRnqWgHFopRems6f/U4=;
	b=qRZtJmliLbNtqNdNeIAffBdQW0bd4xQZiOcF+fvimEQ+T+Q7YOwx2beQVTQpuWmVPXeC
	 mNAVwjVu0DtLJPL8QWLmD9s/TzjBZNdYGVeTJBYN2BDa3o22Chf6Xufy+Gu6ftoJMaSbV
	 zw7GXbtM3zxw6/f1zRVfYBiZdn5g9Brjkh1R6qI07rkyOmAdljgXYMWKqJkSAVYMVh5wu
	 nH9S/PJGN9B9K0ktrW7UHbjDiQsrDX85Q+bcV7rYNNVA4Q8/yAS3RrunM8OoEE8bpw5yc
	 yQuzTJ3cX0bKU/gayNZ9P7FAbGaI0UX07xHEA/LX03btY2tq0496ML77LVV7I6uM6iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZTzMse+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5BEC606A320
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 12:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZTzMse+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68A391F000DA
	for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 12:56:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798116982;
	bh=SVCSeV8NGkJMvexEmJyq7g7PdRnqWgHFopRems6f/U4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FZTzMse+7tk6V9n8X3svBOHYC/Cls5T2xTnyzBqzUlMD7K1xb3xjgqM0W45OxnFqg
	 n/XvpqOfyQVr95b8OA0oqcAEBVSRub1eIUXx4PbIXsdjYMY+t+Ixa371dhtw9NQuOa
	 kznQhuXbfPS7a4E83fO5R27E1sSWynWU3EVt1s0KuDr7NxtZvIt8m1evnaT7vV/DXJ
	 jVc78bZBJtoemhOIm/7BYtpMQ9SHrurQJ2qxL26u3upPgq4f0sRZAFWbQ2M2ax0vuc
	 AyVyWSDCYf086wt8gY3mn22omaqDHeJd21dvH+ocxwKUsGSKCww8gV88GyeOrGuDRO
	 ifNUIwBRJKzRw==
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso4220352a12.0
        for <linux-fsdevel@vger.kernel.org>; Thu, 24 Dec 2026 04:56:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFJZcx+PRf0lq2OfYDUTds0hyI5UhUSdDKjmC6YuNkWouAS4TlDngfPx8i79JOZj6d5QUOM+mAhZsaVJbwA@vger.kernel.org
X-Gm-Message-State: AB4q+uFGyrJI1lpMwUbkSr0+u4af0nulpv3kV61M89VfTFj01gN6zSli
	CDZbYFpjWvzI5dsHGzBpBKamJHY6b5ZZsN40mokO8Kiiof99/LzwGvu7zZOzi+SEGqiAfaj2BFs
	j8K1KBrUG7kDZNSH3F8R0UlTwCKVgfxc=
X-Received: by 2002:a17:907:6c17:b0:c55:7331:add1 with SMTP id
 a640c23a62f3a-c59e139e0f0mr680192166b.28.1798116981110; Thu, 24 Dec 2026
 04:56:21 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223175856.93952-1-zhuruofan.zrf@alibaba-inc.com>
In-Reply-To: <20261223175856.93952-1-zhuruofan.zrf@alibaba-inc.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 24 Dec 2026 21:56:06 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-uQZ9hCJqV_qvNXpoaa9cOfr2TRANngEwSs5WVSPybyQ@mail.gmail.com>
X-Gm-Features: Aa3M54odzMrF5U1xfF5fAxhIr_HxmFbi2cfp7_uGDkcD1J6AIer7AsDiyQK6tbc
Message-ID: <CAKYAXd-uQZ9hCJqV_qvNXpoaa9cOfr2TRANngEwSs5WVSPybyQ@mail.gmail.com>
Subject: Re: [PATCH v2] ntfs: check attribute header length before reading length
To: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
Cc: Hyunchul Lee <hyc.lee@gmail.com>, ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 2:59=E2=80=AFAM Ruofan Zhu <zhuzhuzhuzai@gmail.com>=
 wrote:
>
> The do_next_attr_loop label in ntfs_external_attr_find() only verifies
> that four bytes remain before reading a->type, then unconditionally
> reads a->length at offset 4.  A malformed attribute record with only
> four bytes left before bytes_in_use reaches past the end of the
> resident MFT record and triggers a slab-out-of-bounds read in
> ntfs_external_attr_find().
>
> Require the full fixed attribute header (type and length) before reading
> a->length, while keeping the existing early AT_END handling.
>
> Fixes: a198a0c4b898 ("ntfs: add bound checking to ntfs_external_attr_find=
")
>
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
Applied it to #ntfs-next.
Thanks!
