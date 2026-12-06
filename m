Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796577088;
	b=3EDRTJz+FrUl1Wz6muOtU59mymJVQw3/Fs700dIGNcSkesKGvlRjI0MMy8Sy555/JoYX
	 5oRqvr1DpJoFO7suALNLegQVj7oF7MIbijxB5MT8vm+pULxZ6nnWhBUXAv40oKqT63W7l
	 gEy8+LgYo9P+HPys69OjdTiFr6lxFJ9fOrXDAVhVAGgfMDkxY3/kJ7XGuH+lM1k2YHjyr
	 uOgMXEGYiE3TeZdnxxXqVZ2SwiDmigv0LRTA1bFR2iio6J3tEMpwSWbdWhE2kmkws68HW
	 jY/geF/2kQuAtIryDad6sO5d087HLjz6PNISmz4likxN4FCKQ1uzlKXD/fOeXjPZ40g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
	b=fw3fs/hSlxPO6Gu83pndncOaM67JSYnOg1aGL3hU+YAWNEMRV6I8iN6eTTuzMViVIAGt
	 qn/TLThws+aclnp1XkZuIfP6v+tMSSHxA/11lzmDXik4n/fHDk9uLwSgY9amEfof32gL7
	 586CRC8FZ6VCKlE5clF7XfZ2MyOdiSCHJP08pwArhATAzNwvL+mDgnkrVkHu9gbsRJp+e
	 Z+wVqFv53spKZueXCfSlvbX7ScSdzGA/XYLxxhpT5Ts7MjB5jVNkrbV8vRGu7MYbsvkWD
	 4A39ITlcgAIsmLoJfVLGvmIjYMymAS9UqYfA4uGFSR1Sg87KUd1CyTKpXn4bjcSmmVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dd0jjCwJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1309606A324
	for <linux-fsdevel@vger.kernel.org>; Sun,  6 Dec 2026 17:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1309606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dd0jjCwJ
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bc48670261so5756762a12.1
        for <linux-fsdevel@vger.kernel.org>; Sun, 06 Dec 2026 09:11:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796577086; cv=none;
        d=google.com; s=arc-20260327;
        b=JLXB3Ms9M3DlQAm38vTtM8DysNYRnBliBvCyXhtYrXpjexOxj0aCmZZTrHRBmBmA3I
         EEx+eEDEsKNqwK9QbRwTA3coBCo9TGPgqbmBEZT/tsR4hzukz/f1WPFSs6vQ/xDLo9sz
         Afk6Qx2OmJHkpx8UebYaAzQeTBg8BeGFUkn3FhHv9LAcvkr+MIaX5g+x8kVLyen6NBVP
         C+VMwGjgFZUQ2UkM5RLdSeOTb6whwJqGucut1o3rFJ6OiM9LVlYYRbKrogidtXAHOY4j
         UJcOX3U2IbsTirDGIFxHVEkNdvTcYJK/Ym2N2QRDMgbUz8PGD6MzWX8hafgES0wzT5ib
         gniw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
        fh=bwyvu/TNL5ICWFnsuDGh8+YsMV3II8ZH8nNrKfF4gHM=;
        b=EMcgH/0ort7OdJtyiui9imYveybrSIHDQRfcXthddmzmer+0LzDb89R82tHiirKeB6
         f4wrTUJ2ncMJ4PEjSuYandFY17/SH7J/RvOFHFyykVE/9z2IgD1xi/2yv0vgVSxhxUpR
         bUwGQ5L2MYQYIEuqznXuLtocwgtEwJ2TzfdBObzFDpKKEipbqd9v4dwpfrzmtFySVD9k
         HCrLig56HC6EVr6w0Hlg4WklcbRNB0q1Fug35u4lIIlastF3dqp5vXFzvqn+CDSxAkD+
         je6UHQfkHf4CXetfFr+wEL743V4Mnh7TWBHSDr3Fb94oRCcmBR5O/xKhGLpBrej5c7Sa
         JJSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796577086; x=1797181886; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
        b=dd0jjCwJc0dBSr5O9/RqadGfN4qmOf9ImCnV9DMSbjGek6SiuSIMF3xGF4a2XqPRfa
         l1wWQCig5lPD+pMQqOmvDm68huzIhsBzPezlhvRpSLyW/eQFxt4ObtoPkDEYq0ny1NVE
         Dc7Dw+pbeiQiCM8V3wGLnUvc9KF99k4k9QfG7W2xSjUkUar9+4VeJvfIaV9UvOeL9FLP
         gqpGrq5AtMe+uHNIX3yhcw1wVq49EjDiSh+1HHgqI9m3pToXZQhHMZMNuszbCIIqtxTz
         J9E9wu8ZELNLWIkTFyJ2XwTYFc2vH9s21mvPE2O/1zBWXs/WbnBAMg/tph0RqHRB1YhC
         W6Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577086; x=1797181886;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
        b=rwHiWxZdxDaw6giVQ4AKPsrwsM6wm0TFMNH8eO3Tl4SkafGshayDuNYPrAFc5Eks/i
         q2PeI6fb8OTHiqwkWbjRonnLHtiDs0hMpJb520hXKzCwVqm2CiAnhhSKXMVNwLQX5M4H
         9PWLv+ttZ2RaRbGW8gz+3T4zQtmDqpwYZCcnPZuMqrClrzmPppJ5DhxeSr1GLHYJpYEe
         yzmWsmEP+ShkoF3QLmEsZ8ST30J5NrquaI8PlmyXgh8XkXt9OZtf+T+lrYQfd6nSa36d
         86xKq0vgeLH3M4BXX1wcwibexAqkApMpijx+Xi0xFuYDtyJzNsXHuejtpBNKDwIDe9lR
         WsBw==
X-Forwarded-Encrypted: i=1; AL+hErFDopFZmWUzWsF2t5XsU9W5WVyFJjLcJwTZ3fRGUwCJ8jC24rjIXAqrDSUa8b5l+GzHNbfOxVOar9ufBWOI@vger.kernel.org
X-Gm-Message-State: AB4q+uEDk7mXu7M3pA3aVUFucS4FF59tOgr6GqgUj2Dzn1UePXjE0PQu
	Pp0xjRz2ls4ui67wvwo0hvMvhfcSweRZCiYeB0BvB4IzPRYx+6igl6xWf6RbFB113dZrX+lOZUh
	o+SiK26uu8GUsGJ5pVf32li2pRxctMCQ=
X-Gm-Gg: AZFdTZczcKgq34AIawYrvKYGMwG3t83lDew+6+0jm3JPaMtdcc5V4U0gQI42EobK8LC
	v9IPQ+muhlUKnchhPKr+cX6BC3CJANGAc0V96jmSW4mxnXxOotmaYCHHwUXgqZBzFriR+FqDDbN
	z9/Aqc0R2hfkp7NprIwg9e2E2NrGCOb4wCwo2iF+b9bSAd9l+0j0fRRtNGNiYfdMzifw+e21QRc
	2Q/OZl7PgO/1B8/hoRIvT+AHBI9JtqWi1bDKO9sLmQxWE08bHJaS46osP32x3dHVL7VHDN1t7le
	F3bZmC2leruHzILjJXIZQjIdbbNmWhs42bNd/Q19m5Wz9wP5XD/GAGlawGJBdwwdQsjLVJJPWqw
	YshC7mhlY3+6/ZtRUvItwA3byYUcCEuTiWN+9EVCQcvWGCkpqYNKiVx27B8n/29GrZRYiymU=
X-Received: by 2002:a05:6402:c706:10b0:6b4:8b1e:2866 with SMTP id
 4fb4d7f45d1cf-6bc9c6bc994mr4237274a12.16.1796577086006; Sun, 06 Dec 2026
 09:11:26 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-9-koray.fra@gmail.com>
 <CAOQ4uxjAnmyUak_MqGdRP1yGM29exm6UaK25vBRfXfTXerNVaQ@mail.gmail.com>
In-Reply-To: <CAOQ4uxjAnmyUak_MqGdRP1yGM29exm6UaK25vBRfXfTXerNVaQ@mail.gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 18:11:14 +0100
X-Gm-Features: Aa3M54pltGY74ln3v9ltAyP7zN7kvqiFKu_b6MVcyL4Qkfz5NLe0dDuJclxmzzI
Message-ID: <CAOQ4uxhyGgr_vwT=QaZ7-1r_PLuCQm9538dzO1yHpEoEkz9W_A@mail.gmail.com>
Subject: Re: [PATCH v5 08/12] fs,overlayfs: add fileattr masks support on get
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 10:42=E2=80=AFPM Amir Goldstein <amir73il@gmail.com>=
 wrote:
>
> On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
> >
> > Add transitional get_only_masks selector in file_kattr for filesystems
> > that want to advertise their read-only mask on GET but don't want to
> > receive masked requests on SET.
> >
> > Use it in ovl_fileattr_get() to ask the VFS for unmasked SET if the
> > underlying filesystem returns masks on GET, otherwise ovl_set_protattr(=
)
> > treats fa->flags as the full set of flags and clears IMMUTABLE/APPEND.
> >
> > Signed-off-by: koraynilay <koray.fra@gmail.com>
> > ---
> >
> > Amir, is this commit message correct?
> > This is what I understood, but I'm not 100% sure.
> >
> > I wanted to mention the actual bugs fixed, but since I haven't
> > understood them that much I didn't want to just leave the robot's
> > explanation in the commit message :D
> >
>
> It's ok that you framed it as an API patch which ovl uses, but in fact
> there are no other users in-tree at the moment, only a future one,
> so we can frame this the other way around, as a property added to
> solve an ovl problem:
>
> ovl: do not accept masked fileattr set requests
>
> ovl_fileattr_get() reports the real inode's masks as its own.
> When the upper filesystem supports masks, the VFS would send
> overlayfs masked set requests, where fa->flags only contains the
> flags selected by fsx_xflags_rw_mask.
>
> ovl_set_protattr() treats fa->flags as the full set of flags,
> so for example chattr +d on an append-only file would clear the
> append-only flag. The VFS CAP_LINUX_IMMUTABLE check does
> not catch this because the request does not select APPEND.
>
> Add a transitional get_only_masks selector, and set it in
> ovl_fileattr_get(), so the VFS converts masked set requests to
> unmasked set requests before calling ovl_fileattr_set().
>
> Reviewed-by: Amir Goldstein <amir73il@gmail.com>
>

On second thought, after seeing your answers about failing overlayfs
tests, I think that overlayfs should not report masks at all, instead of
reporting the masks of the real inode with get_only_masks.

The masks of the real inode do not describe what overlayfs can do:
overlayfs implements IMMUTABLE/APPEND itself in overlay.protattr,
does not allow changing CASEFOLD, and before copy up the masks are those
of the lower inode. This would also take care of "bug 3".

So in ovl_fileattr_get() something like:

/* overlayfs does not support fileattr masks */
fa->has_masks =3D false;
fa->fsx_xflags_rw_mask =3D 0;
fa->fsx_xflags_ro_mask =3D 0;

This should be done in the patch that introduces the vfs interface.

Then, this get_only_masks patch keeps your original v5 commit message,
without the overlayfs part. It should document the future user f2fs with a
link to explain why it was added without an existing user.

Thanks,
Amir.
