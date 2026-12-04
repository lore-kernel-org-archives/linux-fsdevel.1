Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377362;
	b=PUmXQ+fRZn+2n0dgkRX1GQO55rCwv3Qqa8Ecw2oQKi9fd/8DqcECnm18e/8ywQ9FQd8w
	 HWXOZYzGhGyXAE2GijVu86VI56ty/Kfkf8goL4pmdCFxyyATw5kadjOdjh619W5+x7oOg
	 ibo8D9V0X8o52EiLqesYvZ3BC80+oqU6/LJ3gtR6Qexkip2Tb1TBxdODKoPbz8hkbJ2l2
	 WpoI+vNfXvkE8c1PbWTFUG110JXRB47O2eFBxyuo13uo6omfWc1flKiBkwZw2wA9UZND9
	 xCoh5XM9UJ/6PX5O6Eckow55SuWsvW/ZuKeFMlSB42DHVLMUBSeppyVm+7fDXtpWl+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=m9eWW33gUqn9seUvts83w/BAVeuwMTEN0IqkIc6ke/Y=;
	b=LiIoZh/1+ym+3IzS5MPZpZpgBt3QTtAFF434SKPFVqUIMZdMPrFPk4xD4Ed49G8ZfzeV
	 rNBPAIz+qKEmSx9DKCBim6epJy6cyfV1DLNsUM7fxSTw1kFcfuJKSmjOdPl2hbJS1e68g
	 AdbmTqsDgJobDqqJQWFjeUqSKnmpfUbAnSj/GH6gU0a54+w89oIOPXGedWipsBz36T21+
	 fP86Zl7Pl/dSxgytrYdb53Cw9SdqrJb8r+Fy9lq8Vi9qNnjnUk1SQI58oGOgH3pynGOwg
	 w9YtJFKuPbBRKqQaAOSWePC2ebDltE7yfOvrDYflphNOD8Uiu7JaIfiN9Me3rTNDHnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="f8/TXfp4";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4154606A322
	for <linux-fsdevel@vger.kernel.org>; Fri,  4 Dec 2026 09:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4154606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=f8/TXfp4
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4b467581b98so5313165e9.0
        for <linux-fsdevel@vger.kernel.org>; Fri, 04 Dec 2026 01:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796377360; x=1796982160; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=m9eWW33gUqn9seUvts83w/BAVeuwMTEN0IqkIc6ke/Y=;
        b=f8/TXfp4IzqWbZ7OUk89rHo68M7GxzX8HnBud1Zfhj1oiKx3xsTRLvO8mhjy8svcaO
         OmEInPTjRjbiHiGsylEkgtlPZH9urXGKI/C/3RooyOb09pmi00s+vSpaXN3Pl39uQlr2
         M/KtOTnHZYGoVuDijkLiuuaxpzNX1EMnvrQAxfV9w2kuJwSo+ZM+R5rXO1FqyYRU2n7A
         DELrzZtsz8omtEF8GRqlnckeb4hZwsTPO6zoJJh0b9SWZU9F5yprZQ7vnmEdQGyJ8wkW
         y12C6QN/D0EWVk4KYuYwEJRKw8vs7uD49UtcDOZrGErShorpfW9byhJXs6T/IVwIbxmT
         pvBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796377360; x=1796982160;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m9eWW33gUqn9seUvts83w/BAVeuwMTEN0IqkIc6ke/Y=;
        b=sAhjCIYkmh4zGk/P3gWiA6oqKTEc4A4QzXliHfwIhS69/GMDsZE7abGZoBe/Rwf0tH
         cFFK3YH/j4Wjebb1OtJUELJo/layTod1f0qo1aR0mU7KYl8Mhp7LIZlHXGqzGYLEFbpb
         qAY/A9U9rqYrOeWPOI+YPEmR3oZvXoUHzdr8x96ikONCwvHTDtK4Nb3FBCFU+u70TiA3
         MYmIteosrKWs6KLGVWlVCnMNKeafJAvQ6KBfResOTVmGOYTKXl9eYPcYhymidwylreE/
         IQDWorjjMlyVifVNtoVUagdAAeZwjdh4p3ZNauDQLvie7Qp8qIGJ5HD5fes0yIt1DCnp
         hEHw==
X-Forwarded-Encrypted: i=1; AL+hErECwdEnI7V1nFbJtpMW1/aThMaFbGYI8lEP4sjiymUAA5gQqjR1se16z7JMS65zHFs+8DLmddv6awgU5qA3@vger.kernel.org
X-Gm-Message-State: APuU4Z9u6RjlIWyoFlHH9JPGkk1Xf8OKlxhwFwMYS/ChOGdDCXrR42GA
	RnkYBtqq7fbY0LYvQAr2YGUuu3PxFtpxXU5sOwBWjNyQG2xzkoArgwQ/+pgVTdhXb/vh
X-Gm-Gg: AZFdTZdIrel9hCZQlKdgAiJNF5OSKb8qenSQJGqxp9ga3eHbCB7d9FbxCqHA8iffKAN
	os/lVMRJhFBNNo6M5NAWPvKY1edLLI0G7W0ITx4KZxpyIIMO50coIBBe3rfy+BukFU5jSctKh6o
	koki44fjlLMPhtMoiVTGIkdAd5KIcYOzEVujeTsPh/zZLEjM9qBMacjI9/TRJA8KAcbkAgJAxZw
	1E0RsAqtAc18dbjCAAxaqpSq8qzL0WWEkQv0zK5BwlkCb8KycR+XwfA0HNRP95CP+eujZ6s6yH6
	hyC7MT1YlKd0QSM7USFXsiFYGS55dWZtOnwY5B1WapFZN/BRhW1TxQk91CfSoKiK3JzHZjqBdpm
	aGnvZjhx1vaJbidnCQ48hwg+ZxAOoevDsTMxmt04C4NfU0vuPFh3JqgAYAGj4XiOb9qQTW/COxB
	ITFpN3kA8xnNyBRqsiu1EMkNIr5+HVjKfYwxmSFCzDmowrYHtBJV3js3CY1wucuE5kA9xTCH3zs
	yIZqvGMC4DKgIDYO/Cl/IAVVnXqpbOkqzE9C8n971DKWs+j948Bovl8bj3uydPhr6qrDtUsAgCi
	5suyyMLZJ3m3eTkWIWxRsRtj9hQHflV3HyyTJP5ilIQGFJKg9FV4tGu5b67E9WEZSA==
X-Received: by 2002:a05:600c:4595:b0:4bb:6a5a:783d with SMTP id 5b1f17b1804b1-4bbeb8e9c5emr22752955e9.18.1796377360326;
        Fri, 04 Dec 2026 01:42:40 -0800 (PST)
Received: from [10.0.0.233] (tmo-084-240.customers.d1-online.com. [80.187.84.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a089sm78648935e9.1.2026.12.04.01.42.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:42:39 -0800 (PST)
Message-ID: <af5baefa121be4291ed1ae39f3d10118da7fab70.camel@amutable.com>
Subject: Re: [PATCH] kernfs: don't take a failed id allocation for a wrap
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Josef Bacik <josef@bacik.io>, Greg Kroah-Hartman
	 <gregkh@linuxfoundation.org>, Tejun Heo <tj@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>, driver-core@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Fri, 04 Dec 2026 10:42:38 +0100
In-Reply-To: <20261202-b4-kernfs-id-wrap-v1-1-99d9a77c1300@bacik.io>
References: <20261202-b4-kernfs-id-wrap-v1-1-99d9a77c1300@bacik.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-02 at 14:40 -0500, Josef Bacik wrote:
> After one failed id allocation every new node of that kernfs root
> gets an
> inode number above 32 bits on a 64 bit kernel, and the 32 bit stat()
> and
> getdents() fail on it with EOVERFLOW until the root goes away.
>=20
> __kernfs_new_node() stores the result of idr_alloc_cyclic() in the
> u32
> last_id_lowbits even when it is an errno. The next id is below that
> value, so id_highbits is incremented as if the low bits had wrapped.
>=20
> Reproduced with failslab on radix_tree_node while making cgroups, the
> inode number of the first cgroup made after the ENOMEM:
>=20
> =C2=A0=C2=A0=C2=A0 before: 0x1000002c0
> =C2=A0=C2=A0=C2=A0 after:=C2=A0 0x2c0
>=20
> Getting the last id once more is a wrap as well, and the stored errno
> covered for that after an ENOSPC.
>=20
> Fix by only recording ids that were allocated, and by counting an id
> equal to the last one as a wrap.
>=20
> Fixes: e23f568aa63f ("kernfs: fix ino wrap-around detection")
> Signed-off-by: Josef Bacik <josef@bacik.io>

LGTM

Please, feel free to add:

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

> ---
> =C2=A0fs/kernfs/dir.c | 8 +++++---
> =C2=A01 file changed, 5 insertions(+), 3 deletions(-)
>=20
> diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
> index 800af10d9511e..95563c73aed78 100644
> --- a/fs/kernfs/dir.c
> +++ b/fs/kernfs/dir.c
> @@ -671,10 +671,12 @@ static struct kernfs_node
> *__kernfs_new_node(struct kernfs_root *root,
> =C2=A0	idr_preload(GFP_KERNEL);
> =C2=A0	spin_lock(&root->kernfs_idr_lock);
> =C2=A0	ret =3D idr_alloc_cyclic(&root->ino_idr, kn, 1, 0,
> GFP_ATOMIC);
> -	if (ret >=3D 0 && ret < root->last_id_lowbits)
> -		root->id_highbits++;
> +	if (ret >=3D 0) {
> +		if (ret <=3D root->last_id_lowbits)
> +			root->id_highbits++;
> +		root->last_id_lowbits =3D ret;
> +	}
> =C2=A0	id_highbits =3D root->id_highbits;
> -	root->last_id_lowbits =3D ret;
> =C2=A0	spin_unlock(&root->kernfs_idr_lock);
> =C2=A0	idr_preload_end();
> =C2=A0	if (ret < 0)
> ---
> base-commit: b8e026b973764a52b92c0cdc1d3cf96f2abc1058
> change-id: 20261202-b4-kernfs-id-wrap-99d9a77c1300
