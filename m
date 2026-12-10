Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908446;
	b=0cptosrUIPkcr/qM2IdtNfQerq6pFKQctaW3HFYmoQ4eXddRTFpGKDzxg9M0NweVdwFb
	 xgwNotDinRROVP0JiDt8tyCnnFs4LOabMBeL/rbK6ZX4iD+LE48dnn8puRSbM2hZEyhWU
	 GZxUlo4478MoyJ+LuMGKnnBc+NmTAtpEpaXhBGfNFfRGmVjuA1XCDsDeQId0Uiw1fOr1j
	 SWTGjn0bnEk/o0XWOF82+sBK4vy6QTw2O5iIrmT7PpqDlly3B9VOuDIkIgfkr8xKC2AFI
	 4Juh+WhNFgSl+VyKA4+TgEVKj2E2f0YQRxpCmiXs358Zz3OSp2WNb01dNweKdM6Xqpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908446;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=J1fElbRIZiDNK45WKdOvExvRgE8IIx3TAbUa7GjSyYY=;
	b=xjJAk3XnCNbSLGFeDZduCcL06zUpk4B+5Cr4uySu9N9lbtesaJUEjpzmDPMad2jWTNwK
	 oCcB9LHN0Bt/P/AD98OJPC5rT/F8quPcW0bSVvN/1kr6IyM5UQ38z6FsRkxxrRDRfUfCm
	 9U1ckfYNd1h/l8QIBkUsaLMtY66iQaBzEui9pgtJXf9IJCOgGj/urK58ScRlI+Z4NIIHs
	 /MwPRM/RFD/lfyTEchmLGBITjpVfGn5u7jKn08ox75bI6DW3YGmYHHtAA3QDIkAPk8Yzx
	 X0Q/IchCHm2dnkXYnWzkxZK8g1jJaA5plXdEi2eRYwBv5soFEsCev3H+mHFPdGpWtRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2xOhs2B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A35606A32E
	for <linux-fsdevel@vger.kernel.org>; Thu, 10 Dec 2026 13:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2xOhs2B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 236461F00A04;
	Thu, 10 Dec 2026 13:14:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908446;
	bh=J1fElbRIZiDNK45WKdOvExvRgE8IIx3TAbUa7GjSyYY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=h2xOhs2Bnou4hQKG1PH4TFt68M5zofnSGeNmuDgXdco4NiZx1YMwpsYFM12t105Ev
	 rToOw6BXeRK3q8DubUkYmpvxVJFzUwutgJRSMEJmS2OFFNFgDg8D28/oBMKrIvSGru
	 1Zmdt6okWOeXW/hzEWIN6V4XRhP54hQqvJsZwXBhRJ8BJc0nKvuzojUgHQJvLrO1Hi
	 IFZFaw2Q1A6CjK9kXK1Nj8pskEXe1S5QTgSR/NyOBMBH7fbRpLn0exRAqWWftGH/XR
	 AnUV/FKy2nvXKJbjrJ9L7HI1ep7cxbsNoqq1jRW6j2slxgj/2pmABkqlyFjVROSvVJ
	 k1JpYYdhawyYA==
Date: Thu, 10 Dec 2026 14:14:02 +0100
From: Christian Brauner <brauner@kernel.org>
To: Erin =?utf-8?Q?Kalouskov=C3=A1?= <erin.kalouskova@nic.cz>, 
	viro@zeniv.linux.org.uk, jack@suse.cz
Cc: linux-fsdevel@vger.kernel.org
Subject: Re: PROBLEM: listmount treats zero file descriptor as sentinel value
Message-ID: <20261210-behandelbar-skifahren-gesegelt-b6f675f6e8c9@brauner>
References: <910ce48a-c982-4c6f-91c3-ec723c3c4452@nic.cz>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <910ce48a-c982-4c6f-91c3-ec723c3c4452@nic.cz>

On Fri, Dec 04, 2026 at 10:33:08PM +0100, Erin Kalousková wrote:
> When mnt_ns_fd in mnt_id_req is set to zero (which is a valid file
> descriptor), it gets ignored and current mount namespace is used
> instead. This behaviour is very much unexpected, considering there are
> file descriptor sentinel values (negative; e.g. -1).

I think we should add LISTMOUNT_BY_NS_FD and STATMOUNT_BY_NS_FD (same
bit in both system calls):

- with the flag mnt_ns_fd is always used, including 0
- without it nothing changes
- the flag together with a non-zero mnt_ns_id is -EINVAL
- STATMOUNT_BY_NS_FD together with STATMOUNT_BY_FD is -EINVAL as
  mnt_fd and mnt_ns_fd are the same field

Care to send a patch?
