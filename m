Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751850;
	b=F4lKdh0aXQvsUlB3UGib//c1I90if9xGVAC8MCu2vDvPOtfiXMcgc8YOoQw2Ypz8sFCX
	 No4fgsMpdW5MCzNhTUPcUsmkWjvPIu735W6+h+pLaSHAvDcp+7BOVvLKaDeaiszp13KVU
	 6ISEzorfcmSfmW7X+k6u8qR5IQ8GU22Sq0Sr8c0EfbsyBk1dL/1cW86jRdUHwaPdwBAbU
	 8vCW/t1qPDHea3JsJWLN6GL3byLGfYWsTfT7UApW/9dvLYXiVCpLprM/j99A9cCuZPiYn
	 7bydz/lYQQEOJrXrZeRLc//nMU4FuJVP2kqE1RUjb8WzWt1oFDLRXupy1cVxB0j2dQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=B4lkRTpcZzHBzibuMqL3oSfwSrVklSaeOB/FaFCH/do=;
	b=btZXl3fpa3NXxg3teS3XfUTZEfdM2YPsuqF7S33xOpQUpT9XyIn/tyf4a4ik7yZil8BL
	 Qw9WMTQ/HEPr3p/CfwxEV1rShl270sYHFjBHcFM33YQCBbnehdQwOFGu60SxsSGe6itsf
	 gigmQMO6m5PPCdqhHiJJapzPRhQJjxfSH+zqSARuPeCaMvPyzoyR89Isc5K5lzbmB872S
	 9FKH6+tpIoSmNaf0ce6GGENMpZRl6ZhODsGL9Cgj6PylE0Qwn8r9fQrnT8hzbyH7uN68w
	 uchjaH3f+MjlWyd+pX5uluaopQ+phGTqAngNm/ZHwSdlOiSJhiuEX2ILsfOLJFx4Few==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWKr1jiD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 454E6606A31A
	for <linux-fsdevel@vger.kernel.org>; Sun, 20 Dec 2026 07:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 454E6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWKr1jiD
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7d2817e9cso11587827b3.1
        for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 23:30:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751849; cv=none;
        d=google.com; s=arc-20260327;
        b=ifmiDqXxZsaXHU852m8EstWprDvDdUZZ+IBbseaVL2/iKktoAECzz3FL/aaTJVUR8o
         I9GtgNW1j0dONNBS8EQBjhSAhkPpNNuYstXbmvM/t+OSIHJjMFTpSljJPT2EbLRxaGqx
         M/EE+PxG9ZQqY3u7Fc2WVosDbhjJPAFP6PaNWVW69J0u3Ob3LnAqbXYS7z81qRW9SdCJ
         nb30ItNd02T6zLBTj8GOQG4vAa9su/WkHSMyAf45AXBQkuseVv4kPgtCy7lSm3MguSly
         /lnCzi/gcdQJe8FvN71MBfhavb3ZsirhKSuHnuMLybGN4q/zt70e7G3JtUHN2k+0Fk3y
         nbzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=B4lkRTpcZzHBzibuMqL3oSfwSrVklSaeOB/FaFCH/do=;
        fh=sVGgBtfln8m3gy++HhrHxqAcv3Qjdq16yUM5olNkDDA=;
        b=rqbWde931trAztUqJGNnIcUjpa9IziEBwGC0o7l769QriSKAA8NGe933TGcj9X+XSj
         YqXWqSom85o6wKo5jlRggqvn88GpNTFgjfk8znK0jAGV78YG7YE+G4HtO3HYi5Lueh2e
         Rj3yNPcubT+pz2jZvKxcxGw3KUXb4uP/NIu4+9pVKjtKCCY/PZ7KtcOaHgRCHFePQX2E
         H6Lb6i0PaCa6ideMuD9no4li5DPGYuGrhLFt1IHifeCbDz+ZruZecwNEkeNDv/Et9nwy
         twuxSE0cbx/K3wLcGL5kBMqJFCq15X/xLO/6MVxcXBxEBQDLD7YaiEH5O0+3roxNdX2e
         KDXg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751849; x=1798356649; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B4lkRTpcZzHBzibuMqL3oSfwSrVklSaeOB/FaFCH/do=;
        b=pWKr1jiD2bxGq4KAMNjQeRRSWPPb9BJXelQZw4Gg2yIsudRO71NsR9gCnMrzXMlyCm
         9A4lCWTVBKaXkExYweB6WsH40WTB6HFC+lmBfm9nWDAKLxmVoCNEOupO2CzxUyEt33Bl
         CykYJzIW70J2KzIIyQjBHHmCyuC3oW0C5s/xMzwtToKJnjVLc1M0kljjqgcmI2zh7F0R
         HwnFIaB2dZffyJh2J6A8QtpYng6JHsZP93xvcRfLRQafabP4tgekjIeSRTTC6+J7ncIu
         dSuqK3RiFKtZOFsRXa3S/eUkQtmn1hUs+94zWt/YDpC3gXplxSP62tBsEqmqy40Hx3z4
         QHDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751849; x=1798356649;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B4lkRTpcZzHBzibuMqL3oSfwSrVklSaeOB/FaFCH/do=;
        b=cxwJOBcCRRSrIMomqnPNXhtScxUHz8tKhbwwEB9dK3LM43VKiX3jmM4z3tqVGgN4mM
         Bp7P3S4iHBywhkkE87i2RklTQ8QNuU+v42C9cRVZz0CQnKq3KRLPNX4dxDJhbZ3OlY9h
         RRf1LVMHdxH3+B8qCK276NDsk61NJkX9sqCYp6tHSBb18vmkm2HuTCuI2Ty8B7qLSaQZ
         v7V3Lw3MrwBltyZ17/+JM7b0KqmXA1O3zWtC+cUXlBYvMlued56METbTnQpu6mP+6Lnk
         IJpOzW0ykYncRoOcM8hJzVODjcb9Du0kItUGhiN5sJ12B/lWsFzokWriiw/o5rZCeQyf
         /Dsg==
X-Forwarded-Encrypted: i=1; AL+hErHFqdiQYWSOEq8e5/jH+u5oCq8MY1hpCixr+eo1o4sF1vIDOE9X8kr0voYo6fdbL9guO3Pet9acrFwoMwCc@vger.kernel.org
X-Gm-Message-State: AB4q+uFoWS0ipy3TmYK6RswfAFPXXBpcr8cMNVR+d38wpr+GHcjHghp7
	+Z0rMlPCXLalSiPrJTpZBSrmzoaf60Xs7m5pCYbg7g+DOJETBsLAdiedlYN2mMjHqfpv5hYSHTv
	K+llKf0hEL/d6C+bzAIKUqW5ZJfgJQB5uAqP3+fymjFeOGIqrrL7u
X-Gm-Gg: AZFdTZdHxsTwdYDXWpfR291fUEkpoQLB/KlttOyKrAwutH7Nd78vYlzaV1nHdjP189W
	Y+yDqBJlIqmOeh1nzSp8q+C2mNcM2izuknNY1xjLrnEd5B2LcYeFB1jVUXCe7SdpOaVBsFHfO/K
	8BKw9/XdGVAoRKDp8zvnbMbI2APMXDyOxUpKJB5uT8f2FBQhkk7T7+Ib1p9pfNG8JNXq+RnB2z2
	pq5/eSCrvK8QNTFGi3ApjKRKUc1hdsebT2//PYfPdoKXgdb1w26Kj+KRo9gdJLkvstURnCR7CA8
	/opgysHixN/0nrxeej1HxxV2hA3OMBcHiuymD41G83sEInW15V03Ksqa7l6ND8g2VmN8jdsPYBg
	M1r0MbzWkTpXdAFkG2Jn+JT2L5xH4Pc/993jszw0HUL2+7BciLbO6m2cERxg=
X-Received: by 2002:a05:690c:4f92:b0:8b1:6e9d:5e1 with SMTP id
 00721157ae682-8b8e2d8cbecmr11118897b3.0.1797751849462; Sat, 19 Dec 2026
 23:30:49 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044318.3905191-1-l1za0.sec@gmail.com> <20261219061005.GC989762@ZenIV>
 <20261219102809.1340911-1-l1za0.sec@gmail.com>
In-Reply-To: <20261219102809.1340911-1-l1za0.sec@gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:30:36 +0800
X-Gm-Features: Aa3M54rDW6-LXUUgkM_ByT6i578GfrIlo-RdxVwywP3ZVXcu2WrQNFidoxC2Y8U
Message-ID: <CAAwbnpdhhv4yr74P6QoK1qFj4mabe8T3EPRof9Rp1N08GyUDNg@mail.gmail.com>
Subject: Re: [PATCH v2] fs: defer filesystem inode freeing after
 initialization failure
To: viro@zeniv.linux.org.uk
Cc: brauner@kernel.org, jack@suse.cz, rostedt@goodmis.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 6:28=E2=80=AFPM Haocheng Yu <l1za0.sec@gmail.com> w=
rote:
>
> A filesystem alloc_inode callback can publish its inode on an RCU
> protected list before inode_init_always() succeeds. For example, tracefs
> adds the inode to tracefs_inodes, which remount traverses under RCU.
>
> If inode_init_always() fails, alloc_inode() calls the filesystem's
> destroy_inode callback to unlink the inode, but then invokes i_callback()
> synchronously. The free_inode callback can therefore free the object
> while an RCU reader still holds it.
>
> Use call_rcu() unconditionally at the tail of this failure path, just as
> destroy_inode() does. This also defers generic inode freeing, avoiding a
> special case on an already slow error path. Filesystems that handle
> freeing in destroy_inode without a free_inode callback still return early=
.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 0b6743bd60a5 ("tracefs: Use generic inode RCU for synchronizing fr=
eeing")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
> v2:
> - Use call_rcu() without testing ops->free_inode, as suggested by Al Viro=
.
>   Keep the failure cleanup consistent with the tail of destroy_inode().
>
>  fs/inode.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/fs/inode.c b/fs/inode.c
> --- a/fs/inode.c
> +++ b/fs/inode.c
> @@ -349,7 +349,7 @@
>                                 return NULL;
>                 }
>                 inode->free_inode =3D ops->free_inode;
> -               i_callback(&inode->i_rcu);
> +               call_rcu(&inode->i_rcu, i_callback);
>                 return NULL;
>         }
>
>
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.43.0

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
