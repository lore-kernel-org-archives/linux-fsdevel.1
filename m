Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796061845;
	b=M16mzyQ3YyYYxUBwbwrt6zUsupzrwL9BSESierhxyYyUO6iXyzgjS65oxP4oayhcebC3
	 ThHiQ1dEuC9gH/vIaJPzp28y8Mj0MCarY9Kud7PmGVAWZiqj5oaAB3w3LoCiFQ0jGjENF
	 VAvkCePdEPnYOtlMG7DUzHK2hTLOPoZrbFczxsjTeQwQxSjN84A6r6sgB524BIYmsEMzf
	 GrRyc+5ib2mZgxlV/gQ+ELnydrbq7tFslyG8tjHi/T8udz2Y6rz8ywbyuOKAJDHbDgs5R
	 f2GaqMIPdv7bcD1czGlZM0SAtyOrnr4/oaiZK0nVdErkkyGTYzlDw4M5OcF0oYv0I2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061845;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=6j56shJRJm4j/QML5ai3yKRpIu5FAqGUudVML9CHqIE=;
	b=SjNI5JRJ9y7vck2ewMTm/PUlnCueuEEwEHJJ/LmtefXo9hzIrCdE5JKhmjvvLq7GOCoP
	 aXYHRepGZUWieZrA6/QGdvwn7LNiycsVwIYMaQhrO/YIeFedm0FJdTCpzDdvHrbup7RxA
	 HgyvdCY0hUA1t42BVYx9zQke+HJHJaYV91J3yCObSv+eK9iZAmpA+x6QJREeAjqXvayVa
	 zaZagg1MLp71VWvZuwZvJE0uOhISC1iGcq0xHPcQ7wcO9jxehULn52wYaC04SCJUz+nPf
	 nHIzBgvCqbBcln/owcA4bBEWy1QoIz+j5cO2ytLNLnG8z+ZAISw21cRnHajT+LFctRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="If5/i3K2";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="dD/yuI8B";
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D23606A31C
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 18:04:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9D23606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=If5/i3K2;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dD/yuI8B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796061843;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=6j56shJRJm4j/QML5ai3yKRpIu5FAqGUudVML9CHqIE=;
	b=If5/i3K2V+vm74uXN4YWoR+7+MHE4xvRoAEqq8/p1g6NYnPQpDakel4KTcdA22ozAiOCAb
	1Xe+2AKHLk2QuoPB33A73hEqHq5TVWSKJLwfvr0jp+A3vmPnVqtVxMJg1E8HPX3TtNcw3E
	+062QX8BeGOP1mWfoggiVUrU3W77/5k=
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com
 [209.85.128.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-49-lEJge1_PMwC7nBPRCQP3_Q-1; Mon, 30 Nov 2026 18:04:01 +0000
X-MC-Unique: lEJge1_PMwC7nBPRCQP3_Q-1
X-Mimecast-MFC-AGG-ID: lEJge1_PMwC7nBPRCQP3_Q_1796061841
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b4bb8bf464so163436487b3.2
        for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 10:04:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796061841; cv=none;
        d=google.com; s=arc-20260327;
        b=rN7LW6Lphj17IBfWA8Ai7cWN/CZiLa1dRrnwn/XWqUU/fVRgVMwgvrrFcJFib3gjV0
         B6yKqf2DyG9JhhVlvqSF5F7W/fxzLj6yh/JAlar3Jsg3v8yjQtW6Hh4qpbbquPVZ0MMN
         eyuCR+st5u2X1MGdo8xsy+WOlA1uw5JOEFpEE8n++REVakhBCrEkBEjBPt5s1/m3+PIV
         UQzVgRzDNZYwDeaQJXDFn0Yqg8aa+qm3eS7USdc6WP6+VtH8nulU8fdStcPURiRp5P51
         6VLfaKsiE0vnXRI2cjeE0iSd4ngmN91n0iQSqZ96Bf9zEJ2gQlT8bzpPJ3YEtC+htEe0
         FWqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6j56shJRJm4j/QML5ai3yKRpIu5FAqGUudVML9CHqIE=;
        fh=cppxGx6xMkI0NeaGpP4r4hPoX72oe7/EkwM7iD+sNIM=;
        b=j8hFmfjlS4po3LOQznwgI4KNU3541wAaUCMfzPFySVyp7bgfyLpnPNH2ZJdil/8Uot
         ZibHGVdH8PDdw1Go3PDpDMA5eCpWzAyozmycEdDwKMGKXfrmzCicHB+f23jszMty/cPw
         L6MF2m87X77g5n/THfBMCVnqAwfXtyrfF9QDe2n79kWioWhEJskqccbxSk8Yfhy+EfW5
         cdgRgYo6sQlfmD1FPvh4i6z2BKnTcmAMYiinCQmOEimp+U8S3pCKKExE3cy0ObDzkKCw
         XLFa385xd0gE+2OZXaS4YpMVxahI9I6h2CVweJmUlIuBYk69WI3Zm+YOk64PwTOUQbbc
         HaQQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796061841; x=1796666641; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6j56shJRJm4j/QML5ai3yKRpIu5FAqGUudVML9CHqIE=;
        b=dD/yuI8BNdR1mXNV5G4kXtCQOsnDf25EQsyyTb4ql1eR3w2Rjg5a/oPKHU/C/FR5Wn
         Ul1EVBPMGYargYEjGkb1iCYTc8hTVHhi+i5YtBhNZb9bmZY9ff4ilnB9kgKkExABXyiY
         /ZlYvut3tUsR8zSoyuSLRWj7F+BEG+Co9up3Tfvs1/AoQXcBKqrcF2DqMpX0gnkdzD3l
         ZJH4MbzIBiamNKO2peWItVWz++Bg0cBGnTuwxm30ukir4sKbkbqn9sqxIWY+UpYI5jpY
         QdWh/njXeTn+uNPmO9fRJKYqX8a4jBMlaYnZapvoY4HMrz5wyOTeEOmBxUmKT/qDP+pS
         rh/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061841; x=1796666641;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6j56shJRJm4j/QML5ai3yKRpIu5FAqGUudVML9CHqIE=;
        b=zDArw+tBC4AR6qFRIPbH/7dvO820KUVcw36w0WO0NMGdcmLjTvFN9IFE5/CcUwTgBT
         AWE27F6J30DGixMeGhyT9A+FO9t6/utzm0+N+y6UCdRAUvGwUjLKTBzx3QASNqnutHfI
         175o9HDKwg+12iNYbIQSHR1Cj91CF0qSsa6ihLMfSrSSg/jgRmMFTSnpulNKv8LGixTh
         SIhhqNfGy6OAxaLfrnOw+9bdhJNFUckQ2tdoTftISVdMlxeaaY+TsWL8LsFk0r2vQuCi
         4YBqpNaK+rBTq68jGJcC9pnBGXh5C6awZcKN7U6MgWD01glkwyINsKznadOpP0sbLBuk
         X/CA==
X-Gm-Message-State: APuU4Z92oqFzrmx6AmwHRGOQ1eF0p4D8w3iG1H6HL/juSZ+Tq1CNCVDv
	bbybkH58EnUAcnyOs1NBioe7HtYWqVyWsFxCLn6N3FxMqDqeU1Z3koChHZ5gUywc8N26yKIwzff
	5OAL8s6Lr1b9net9uw/grKzAb3HdUwOmyCoLzw4+jW34QuNlTj2jLKBVXZvhNiiIgJyS7eZbgA+
	eejJoMNPMP8fiuoEzvDO3ukm6Q5vFGrkidg/Bs78sA6Q==
X-Gm-Gg: AZFdTZen5l2vhzBcmyrqJW1m6gweq8obNwk8Z+Rd2Ba9PLT9hJ2XbPBwXTwdCgsanve
	JFXfl+fQ18eAxcKTOOnLO9F5xEQjj7mFQ9x77Jqxs9Zd6kM80o9Bx862/OQrss7sDChXm79oKf5
	JqBsUT73/YK2n2BVsUYzZjIj3tFrueP5My96oYPi/3/qe6WVS9Abu94kKni0+gff6nW1pEmXhKj
	Tsf6SnvNSzcg5LUSJRQ1bVITExBYEPRvcWKaoRgNKM56Q==
X-Received: by 2002:a05:690c:4d4a:b0:8b3:ba8c:2e77 with SMTP id 00721157ae682-8b52047e4a7mr115597487b3.33.1796061840860;
        Mon, 30 Nov 2026 10:04:00 -0800 (PST)
X-Received: by 2002:a05:690c:4d4a:b0:8b3:ba8c:2e77 with SMTP id
 00721157ae682-8b52047e4a7mr115597017b3.33.1796061840297; Mon, 30 Nov 2026
 10:04:00 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-work-xattr-at_fdcwd-misc-v1-0-ab8a1727f992@kernel.org> <20261130-work-xattr-at_fdcwd-misc-v1-2-ab8a1727f992@kernel.org>
In-Reply-To: <20261130-work-xattr-at_fdcwd-misc-v1-2-ab8a1727f992@kernel.org>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Mon, 30 Nov 2026 19:03:49 +0100
X-Gm-Features: Aa3M54oqcZCkEmkg7mnBSakBwc1ESs0jdBqFu0wi52UgbERHki1iizdVd3lMgus
Message-ID: <CAHc6FU5hc5h=zZd=2=0x_5_MX4s1Lb3cTis7MuMnuR0XKA_PaQ@mail.gmail.com>
Subject: Re: [PATCH 2/4] xattr: let listxattrat() and removexattrat() handle AT_FDCWD
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jan Kara <jack@suse.cz>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, =?UTF-8?Q?Christian_G=C3=B6ttsche?= <cgzones@googlemail.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 30 Nov 2026 at 16:52, Christian Brauner <brauner@kernel.org> wrote:
> Commit f520bed25d17 ("fs/xattr: Fix handling of AT_FDCWD in
> setxattrat(2) and getxattrat(2)") made setxattrat() and getxattrat()
> operate on the current working directory when called with AT_FDCWD, an
> empty path and AT_EMPTY_PATH, the same way fstatat() does. listxattrat()
> and removexattrat() didn't get the same fix and still fail with EBADF.
> Do what setxattrat() and getxattrat() do.
>
> Fixes: 6140be90ec70 ("fs/xattr: add *at family syscalls")
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

> ---
>  fs/xattr.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/fs/xattr.c b/fs/xattr.c
> index 8e7cceeb0d23c..0c59dfcbe6958 100644
> --- a/fs/xattr.c
> +++ b/fs/xattr.c
> @@ -1026,7 +1026,7 @@ static ssize_t path_listxattrat(int dfd, const char __user *pathname,
>                 return -EINVAL;
>
>         CLASS(filename_maybe_null, filename)(pathname, at_flags);
> -       if (!filename) {
> +       if (!filename && dfd >= 0) {
>                 CLASS(fd, f)(dfd);
>                 if (fd_empty(f))
>                         return -EBADF;
> @@ -1127,7 +1127,7 @@ static int path_removexattrat(int dfd, const char __user *pathname,
>                 return error;
>
>         CLASS(filename_maybe_null, filename)(pathname, at_flags);
> -       if (!filename) {
> +       if (!filename && dfd >= 0) {
>                 CLASS(fd, f)(dfd);
>                 if (fd_empty(f))
>                         return -EBADF;
>
> --
> 2.53.0
>
