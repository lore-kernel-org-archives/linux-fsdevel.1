Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039812;
	b=wGG/DwPKOUK557umRCo8lyrEcnYQzQA5ujb4B7syFBbtzQEgX/UdIx998V3blWFs/9qH
	 rP3xT8jZF+Ag348SONBN7n+1PgamHKzYIT6N2alJPO2xQmBuTw9Vuntq50/0y2Ad1QkG7
	 xYTRJQK/1G5tSRp80tO/0QCH/Cei1yFn+N/ph6r/qCJV6oNisTJOKF84N93ko7ZQbR2RD
	 wnZIi71yucRPzpr01jMzyCiv0NX4XsaGuR5EkVbDq49WaeDmNgTcvYjl4h6KxMdAZwyU7
	 31Doe2LwpSmOuvUlszJ5RgYb8NuM/MtEp1CGEUBTwPDh8hTb8EXC9HaLxszi0c7bQCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039812;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HGTUTGczEXnqyTdv/uYRIWaGzol2h5MUW2uxiBUDqc0=;
	b=UBAEAGC5ERwiU7Kef/cn6+THPbiWlXgXfnDPSIPepk9FV87B8NCwvIoxjgg8vqFhBnP8
	 JOWPG4M6BgZD/CRjKPZNMWjHh69taVQz0lDyqcyOdxNKpthO1Su442JNcW2MAJgVaoMSl
	 4lZFMoAP98kTDFMnYvuAGVtG7Bky4BsDKAo/+fXhEIJLGcbPJobLOLqSOIf7HBmNjp3vJ
	 LWeiQ/nqqk3RIDXteTTs6DBFh5yQJL5iSNK6q+5wLZ/7dqbFZVMPl1l+DhDr437m3t1oY
	 YSpFfRxOrcLhQB0K40G8/0GvDdsI0xuItU2CtWuYvHF8GLLo0bH2SZTwArzAooTGrmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kcivf65Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2151A606A327
	for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 01:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kcivf65Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A51F71F00936
	for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 01:43:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039811;
	bh=HGTUTGczEXnqyTdv/uYRIWaGzol2h5MUW2uxiBUDqc0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Kcivf65QG5i24RAKxGTirbQJXWvbQ/bFxKG9vFNreS0Fa+IKKmLS8Q+cOjDlYvfCM
	 8EV/Yhhsb59DdOAa2Qh2Dx1iuVvZWJAj7lFkqqXe+Qk8C1uuq2HtjcqeIt8NlufG14
	 7QMrPK7uiPypPNaC+b5JtNFMiS2nbl380yqgKJc0h4ZC5Wlhq0znRVdGYm+wp85vF4
	 zfDi1ahOyQKljjX5dHeDFMF+5p1qtGeZEAOKOn0EtV+WqvvVAPwuJ7jcjtMi/4csqL
	 rA0XMYpj4ILKaz1qlzDfa6StVRv7Cd34gNrkoUU1rBGrPti3qN9hZYAosJ/tRu23MO
	 lFKU87/Ak5KIw==
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so1628168a12.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 11 Dec 2026 17:43:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHx4IIkV3VR+82bwDa02t+g3ncNk217D2BzSP/aokol9zcH1ja1Mv5Uo18DHVOZXm8ldV8JLSuH7o02PgHe@vger.kernel.org
X-Gm-Message-State: AB4q+uHsz1Fp+eyE+76CEebhY3XtjW0Yk6nYOKwAl8eBWcsDJZ1PrfAE
	havZNCVYz/ZmgY15UnJORjj6L3dKITvvV26qufrAa4GZ+Ikpx9CE34k38uUFQAoblGGQ46K29Qj
	8XtHaNEMUSoGxHuFn6KS3uvyw2l8d0s4=
X-Received: by 2002:a05:6402:c51a:20b0:6ba:2b11:9e21 with SMTP id
 4fb4d7f45d1cf-6c36c66db2emr30135a12.23.1797039810323; Fri, 11 Dec 2026
 17:43:30 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211142232.51609-1-joasantonio108@gmail.com>
In-Reply-To: <20261211142232.51609-1-joasantonio108@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 12 Dec 2026 10:43:17 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_ieqF7NtaLhOmqGR-wVs4xcqk2KeLYRJjGYX4KqcgvRQ@mail.gmail.com>
X-Gm-Features: Aa3M54pzXfuCLUC-E8MZ8MDbGGSkByARtqdbP6NuSwZWLay8eI-5WTzLLVU2tYg
Message-ID: <CAKYAXd_ieqF7NtaLhOmqGR-wVs4xcqk2KeLYRJjGYX4KqcgvRQ@mail.gmail.com>
Subject: Re: [PATCH] ntfs: reload the extent inode array after retaking extent_lock
To: Joas Antonio dos Santos <joasantonio108@gmail.com>
Cc: hyc.lee@gmail.com, ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 11:22=E2=80=AFPM Joas Antonio dos Santos
<joasantonio108@gmail.com> wrote:
>
> map_extent_mft_record() reads base_ni->ext.extent_ntfs_inos into
> extent_nis under extent_lock, drops the lock to allocate and map a new
> extent inode, and then retakes the lock to check whether another task
> attached the same extent in the meantime. That check still walks the
> extent_nis pointer read before the lock was dropped, up to the current
> nr_extents.
>
> If another task attached extents in between, the array may have been
> reallocated and the old one freed with kvfree(), or it may not have
> existed at all when nr_extents was 0, so the loop reads freed memory or
> dereferences NULL.
>
> Reload the array pointer after retaking the lock.
>
> Found by code review; build-tested only, not runtime-tested.
>
> Fixes: 115380f9a2f9 ("ntfs: update mft operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Joas Antonio dos Santos <joasantonio108@gmail.com>
Applied it to #ntfs-next.
Thanks!
