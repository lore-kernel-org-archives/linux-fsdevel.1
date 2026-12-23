Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798059606;
	b=rlDFmzjtK85qmTVDNjSMPt/ooeKYCqusBXsUNUz+3RqAgmDtwqQH2lnUlvZAWv5hphfG
	 Rh3eR57ING2L9aPWJCLuvig4tHOEQEFZk6301VXoiPnQwargRbpA3/WiH8G6p+lZ4C11B
	 2Ftgfq7OdehrDQxxEo4ixkN4UsmQhoyJrYPT/qoUtGKNGj/1upy7o5DuVY2jJHGWG0t2i
	 0H/7TNC1KsY1CTLO86JVF3w76hSnJEmmIttSDsQCqj2FzDHNMInpyoRcXGqqlSFfGt1Rr
	 hPBvwhmkYBi3GJJPMmSRHi5c7057nSjMzQqFOLmM0FMaYrnIxPMIDRoKuRUL3usr5Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798059606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=sPWPOTfM+8uYOYUnWQ2OR/6v2BJrolQP9Q7GrS8r/UI=;
	b=v4XVZNbKglpPk3V0gSoxhMHgfGUr0bVIoyMFaQ2+AXpNI1ykwrIeRJpzBimUUdhnfqqj
	 aXh1SKE6FLn4O4CPcYDviomhOHhO9/eIembUPpZ64ByCYqO+q3IIXTKvoyXu7rZN641dC
	 EPizV2jzX8WgKhTHRQ9JNCEdLdvrMsMj3VGxaU/mNvQxRgCcBT6eIIlD5DqJzvQ5W7wHN
	 FwdBEGB+22FwUOAM+TxqOcY/cmfuyenqOuKySOzkNnS932YuDCyMghvGlUzhgw5Jd83rP
	 kHY/bLAzrf9VLJFnfwKpN3CjmrsTxyDDIbjCGxa2L6DG558f8XCmDKD1BfQxCtiaqtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hONqktJN;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BEA5606A334
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 21:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BEA5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hONqktJN
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b7a47e4595so22755347b3.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 13:00:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1798059604; x=1798664404; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sPWPOTfM+8uYOYUnWQ2OR/6v2BJrolQP9Q7GrS8r/UI=;
        b=hONqktJNJ95Kscdr3pXAItJemh8PbcfcHGmrbkq4gaXzGE3bs23JFAgKq7eC433Wkz
         N9j3z5teRvWUigPnQWJY781H1NDk/NqDRG303wBQ22cl1hW8Ewv3oeFF3tIW/2hzcsFZ
         LbrY9oReeYku3NLfQMViZ6R45/Sk7sSuRDC5PRaT3IeJFHj6HX36VqU62Ljz1LRDaQ1z
         6MMyqnE38miR2Ua11MHFGoKp4VNa4sQ71UGLvMb0VhnsTGBTO/Qtd4Hee5TJClK4YDdh
         NZdMrVkhVOv2VhaQuU4Hs0L6wpbP6MFCmXnWUtcAXxHzfEfDJFEauTv+KbC3rXHdQbIU
         MMdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798059604; x=1798664404;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sPWPOTfM+8uYOYUnWQ2OR/6v2BJrolQP9Q7GrS8r/UI=;
        b=i8NzpRvVnIwDTYVgNPurcU/4kOs4gx2Vrb+K+DMG69A8vR5ayJHwDJo1rzm2JMwy4o
         Kh5rbqf5TCov35JnolAeayneeHejTJJ2frFAP8a3ZQZ2sVoQ2w6bfKBC4jfO/4f1gBpv
         IawczXWCy8oZOUeo82DxtaTzEJphnLU8+NOzgic9pw9EgHqlI1R7Lo/YaA0CV6uLoSXE
         3BWUck+M7P9gtwV/boRxZHTsmOyoeCpZI38uh4QgdvbonfPS9LTa8hgG6SzPs/oo+VwT
         CbyMpuZ+suPk7DoMeizd2Vf+s1ZCYys/HpOojXcrErruA6m8y/BhPMWrQdRA4Z07QF88
         mtYQ==
X-Forwarded-Encrypted: i=1; AL+hErGMc1/+7q5hq05/gbdzlLTOAaWJrOxQUud+Cwtbz0v/3xOvWv2xIn19+jw0slvYQQP2qFBXC2DduHJdouZ6@vger.kernel.org
X-Gm-Message-State: AB4q+uHjA52cQXlkb1p/ztVB45dpRw7bcheiHQqn2LQ4Cue94h+vAZhD
	lgDp11mNSl32yU4EwJLYAhLpIqrWcG73LiQHOHRmb+oeyYMyKBNeGivrdozK+dxiYAbShleCgpI
	MCgDU
X-Gm-Gg: AZFdTZfxjjb/4L3rpJ1A1zurqv661xvok4DuygQDSZ9XtS1tsZ00YTKRxEGjvs9Ngt8
	QEwMnY1Nry5Zao7wJ5JbU3yXjvdaF/7gfTyx4jdq0py68QNpXFToVMjBOQ8aCeSrkeEX41wByeY
	htOHS+3ryQmN6gHIyqD2iK+6/PVLgp/iXBzCay9D3Iio9bj7Ih0Jlo6LKJOAlKM9dOmzJdCMWTw
	aN3QO85cBCLo+idU4DwXcK+wqWYmLn9WWSnYCZtic1YV2MKMLgkjhvg5aUURGq/2LaEbxXM28ty
	njIGF9tU/bhTb63KANpI1HsvXi1hCykU4T8OKCyUqOQf9zoc8/qT3ZEvGVZf/6iPpB6MXKm0ptK
	lfJmEmkKGuNJiYZ3AgIBWoLj4tnRDZliCa1+Uim07dX3ZGwrx58WDKuWBgDNwp8BcYFMa3CezTU
	wqdNq4LUrJYzVCwk0ZmaSKWxEL8f7FsbeJyfnQbKwNHIe91J5TkUCMBfQTUP8csk2+v41HC2x0K
	K24t0Jo3tyNkymoXjxht5GIAgEzQxW3zRsxWRnZ73sPwloqLlnho1glodyQNf9dGU85W1vRRFPB
	iYjer9VUgjOigq7JC6ZAnzwG2VFxhtPK5mWQQTkkggppvd/tV6M/jQEjyqwjMhbk3S06kFad+Cq
	6onHbDZvQnASKmsxASJNLmU2Hj7sRve8C1i9eYynnrv1Cvb9vmSpOtoAiBvFsU1v6eTVgbU/nlI
	UvlgbGoKiGBkyyzuBLI4rdAlmEjNgZdf/jikuz1tnQ
X-Received: by 2002:a05:690c:88:b0:8b8:f9a5:5987 with SMTP id 00721157ae682-8b91932698emr23735227b3.20.1798059604392;
        Wed, 23 Dec 2026 13:00:04 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:687a:ed21:5a07:f8a1? ([2600:1700:6476:1430:687a:ed21:5a07:f8a1])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b903e13000sm44845797b3.43.2026.12.23.13.00.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:00:03 -0800 (PST)
Message-ID: <86b2f8227096601ef8f32fa3536fcea38a45c6aa.camel@dubeyko.com>
Subject: Re: [PATCH v2] hfs: propagate errors from B-tree parent updates
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, Yangtao Li
	 <frank.li@vivo.com>, linux-fsdevel@vger.kernel.org
Date: Wed, 23 Dec 2026 13:00:02 -0800
In-Reply-To: <20261222224040.15289-1-davemadmaxxx@gmail.com>
References: <20261222224040.15289-1-davemadmaxxx@gmail.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=mQINBGgaTLYBEADaJc/WqWTeunGetXyyGJ5Za7b23M/ozuDCWCp+yWUa2GqQKH40dxRIR
 zshgOmAue7t9RQJU9lxZ4ZHWbi1Hzz85+0omefEdAKFmxTO6+CYV0g/sapU0wPJws3sC2Pbda9/eJ
 ZcvScAX2n/PlhpTnzJKf3JkHh3nM1ACO3jzSe2/muSQJvqMLG2D71ccekr1RyUh8V+OZdrPtfkDam
 V6GOT6IvyE+d+55fzmo20nJKecvbyvdikWwZvjjCENsG9qOf3TcCJ9DDYwjyYe1To8b+mQM9nHcxp
 jUsUuH074BhISFwt99/htZdSgp4csiGeXr8f9BEotRB6+kjMBHaiJ6B7BIlDmlffyR4f3oR/5hxgy
 dvIxMocqyc03xVyM6tA4ZrshKkwDgZIFEKkx37ec22ZJczNwGywKQW2TGXUTZVbdooiG4tXbRBLxe
 ga/NTZ52ZdEkSxAUGw/l0y0InTtdDIWvfUT+WXtQcEPRBE6HHhoeFehLzWL/o7w5Hog+0hXhNjqte
 fzKpI2fWmYzoIb6ueNmE/8sP9fWXo6Av9m8B5hRvF/hVWfEysr/2LSqN+xjt9NEbg8WNRMLy/Y0MS
 p5fgf9pmGF78waFiBvgZIQNuQnHrM+0BmYOhR0JKoHjt7r5wLyNiKFc8b7xXndyCDYfniO3ljbr0j
 tXWRGxx4to6FwARAQABtCpWaWFjaGVzbGF2IER1YmV5a28gPFNsYXZhLkR1YmV5a29AaWJtLmNvbT
 6JAlQEEwEKAD4WIQRVwwtrZ87KC0La2wQ5XNnC34RAdQUCaBpd7AIbAQUJA8JnAAULCQgHAgYVCgk
 ICwIEFgIDAQIeAQIXgAAKCRA5XNnC34RAdYjFEACiWBEybMt1xjRbEgaZ3UP5i2bSwayDwYDvgWW5
 EbRP7JcqOcZ2vkJwrK3gsqC3FKpjOPh7ecE0I4vrabH1Qobe2N8B2Y396z24mGnkTBbb16Uz3PC93
 nFN1BA0wuOjlr1/oOTy5gBY563vybhnXPfSEUcXRd28jI7z8tRyzXh2tL8ZLdv1u4vQ8E0O7lVJ55
 p9yGxbwgb5vXU4T2irqRKLxRvU80rZIXoEM7zLf5r7RaRxgwjTKdu6rYMUOfoyEQQZTD4Xg9YE/X8
 pZzcbYFs4IlscyK6cXU0pjwr2ssjearOLLDJ7ygvfOiOuCZL+6zHRunLwq2JH/RmwuLVmWWSbgosZ
 D6c5+wu6DxV15y7zZaR3NFPOR5ErpCFUorKzBO1nA4dwOAbNym9OGkhRgLAyxwpea0V0ZlStfp0kf
 VaSZYo7PXd8Bbtyjali0niBjPpEVZdgtVUpBlPr97jBYZ+L5GF3hd6WJFbEYgj+5Af7CUjbX9DHwe
 GQ/tdXWRnJHRzorxzjOS3003ddRnPtQDDN3Z/XzdAZwQAs0RqqXrTeeJrLppFUbAP+HZTyOLVJcAA
 lVQROoq8PbM3ZKIaOygjj6Yw0emJi1D9OsN2UKjoe4W185vamFWX4Ba41jmCPrYJWAWHfAMjjkInI
 Pg7RLGs8FiwxfcpkILP0YbVWHiNAabQmVmlhY2hlc2xhdiBEdWJleWtvIDxzbGF2YUBkdWJleWtvL
 mNvbT6JAlcEEwEKAEECGwEFCQPCZwAFCwkIBwIGFQoJCAsCBBYCAwECHgECF4AWIQRVwwtrZ87KC0
 La2wQ5XNnC34RAdQUCaBpeTwIZAQAKCRA5XNnC34RAdew7D/48vw8dfTLcVjp4j6qUH9rOuXp5A2b
 jCEPeI0oOwRdqkyiGzUfUprHM48owvvye5u1mUZnKp8BWDDsjX4ddmhdloY0+6ecRAG73xlWMFKVK
 4P5XGnHU9A2JOtRhnOWQfPTgFhy69BSYyOeG3e5J+xPyUUBeHajbMVPKnD10NMCx8Ux1D2bv8OWbv
 3DvpUNx9D46UhBmkwIfrQWBkr0OGD2AXFfPqo08c3jcJMOAEc2vBI08Fij9o1gHwP2suFaG0X6jUN
 sy6KPOKg7TVMXtMzxNsKGyFxC1pG7lv+oaEBT6TJSVs/pm71ZrOezQANRzvBeXNUixWienTdAEG8a
 x4uOf3EF5WvYUhDiY8XBJyRv2ZnKJmBxZ3jPStadSuh3Bmo4mNgRVpFXrfb7h8oJC1l1WGdJa9aWi
 xUedku0/nH+nZMTqrtWYkXoLxaMswVM5S4f3pYKd7VlHxtlZiQ95RqQd5uWYcEN6xaSvAO3Cs4Co8
 D6etTHtKPcx1+d0x6BvkBvqNJ5yCiuzPPnKE6E0ss52KKvQt3injPyfe8ffofbW4s2nlEL1s0DoBv
 JslCebuQ6+Orb/Sl6zictIsv3XMq3jGFeZcDg2hXzngOC255+b0Z/To7jINTxYQot8jCOJQOLplxc
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-22 at 22:40 +0000, David Maximiliano Hermitte wrote:
> hfs_brec_insert() ignores the return value of
> hfs_brec_update_parent(),
> reporting success even if updating an index key fails.
> hfs_brec_update_parent() also ignores failures from
> __hfs_brec_find(),
> leaks a bnode reference when no predecessor record is found or when
> hfs_bnode_split() fails, and ignores failures from the recursive
> hfs_brec_insert() call.
>=20
> In addition, when ascending to the parent node in
> hfs_brec_update_parent(), fd->bnode is left pointing at the child
> node
> that was already released with hfs_bnode_put(). If a subsequent
> iteration fails and returns early, the caller releases that same node
> a
> second time in hfs_find_exit(), triggering a kernel BUG at
> fs/hfs/bnode.c:540 (hfs_bnode_put()).
>=20
> Similarly, when a node becomes empty in hfs_brec_remove() and the
> code
> ascends to the parent, the return value of __hfs_brec_find() is
> ignored.
>=20
> Fix these paths:
> - Propagate hfs_brec_update_parent() errors from hfs_brec_insert()
> and
> =C2=A0 release any pending split node reference.
> - In hfs_brec_update_parent(), check __hfs_brec_find() (accepting
> =C2=A0 -ENOENT only when a valid predecessor exists), release the parent
> =C2=A0 reference on error paths, keep fd->bnode updated to the held node
> when
> =C2=A0 ascending or returning from a failed split, and propagate errors
> from
> =C2=A0 the recursive hfs_brec_insert() after dropping temporary
> references.
> - In hfs_brec_remove(), check __hfs_brec_find() and fd->record < 0
> when
> =C2=A0 ascending after unlinking an empty node. Leave the trailing
> =C2=A0 hfs_brec_update_parent() call ignoring errors with a comment
> =C2=A0 explaining why: the record is already removed and the old parent
> key
> =C2=A0 remains smaller than all remaining keys in the node.
>=20
> Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
> ---
> This follow-up applies on top of the reviewed HFS v2
> ("hfs: check parent lookup and __hfs_brec_find() after split")
> rebased on vdubeyko/hfs for-next (2c73838e66db).
>=20
> Changes in v2:
> - Dropped error propagation from hfs_brec_update_parent() in
> =C2=A0 hfs_brec_remove() and added a comment explaining why ignoring it i=
s
> =C2=A0 safe, per Viacheslav's review and test results.
> - Checked __hfs_brec_find() and fd->record < 0 in hfs_brec_remove()
> =C2=A0 when ascending to the parent after unlinking an empty node.
> - Documented the kernel BUG at fs/hfs/bnode.c:540 (double
> =C2=A0 hfs_bnode_put() via hfs_find_exit()) in the commit message.
> - Split multiple assignment (fd->bnode =3D parent; node =3D parent;) for
> =C2=A0 checkpatch.pl --strict.
>=20
> Validation: scripts/checkpatch.pl --strict reported 0 errors,
> 0 warnings, 0 checks. All fs/hfs/*.o objects compiled and linked into
> fs/hfs/hfs.o with W=3D1 and zero warnings on vdubeyko/hfs for-next.
> Runtime xfstests, KASAN, and lockdep were not run for v2.

Thanks for v2. I ran it, see the results below.

> =C2=A0fs/hfs/brec.c | 44 +++++++++++++++++++++++++++++++++++++-------
> =C2=A01 file changed, 37 insertions(+), 7 deletions(-)
>=20
> diff --git a/fs/hfs/brec.c b/fs/hfs/brec.c
> index 8ef270fa3..a218db64b 100644
> --- a/fs/hfs/brec.c
> +++ b/fs/hfs/brec.c
> @@ -146,7 +146,11 @@ int hfs_brec_insert(struct hfs_find_data *fd,
> void *entry, u32 entry_len)
> =C2=A0			hfs_bnode_put(new_node);
> =C2=A0			return res;
> =C2=A0		}
> -		hfs_brec_update_parent(fd);
> +		res =3D hfs_brec_update_parent(fd);
> +		if (res) {
> +			hfs_bnode_put(new_node);
> +			return res;
> +		}
> =C2=A0	}
> =C2=A0
> =C2=A0	if (new_node) {
> @@ -205,6 +209,7 @@ int hfs_brec_remove(struct hfs_find_data *fd)
> =C2=A0	struct hfs_bnode *node, *parent;
> =C2=A0	int end_off, rec_off, data_off, size;
> =C2=A0	int src, dst, len;
> +	int res;
> =C2=A0
> =C2=A0	tree =3D fd->tree;
> =C2=A0	node =3D fd->bnode;
> @@ -229,7 +234,11 @@ int hfs_brec_remove(struct hfs_find_data *fd)
> =C2=A0		hfs_bnode_put(node);
> =C2=A0		node =3D fd->bnode =3D parent;
> =C2=A0
> -		__hfs_brec_find(node, fd);
> +		res =3D __hfs_brec_find(node, fd);
> +		if (res && res !=3D -ENOENT)
> +			return res;
> +		if (fd->record < 0)
> +			return -ENOENT;

I would return -EIO instead of -ENOENT when fd->record < 0.
It means that the index node is corrupted, and rm would print "No such
file or directory" for a file that exists. None of the callers handle
-ENOENT from hfs_brec_remove() in a special way, so -EIO is safe there.
What do you think?

> =C2=A0		goto again;
> =C2=A0	}
> =C2=A0	hfs_bnode_write_u16(node, offsetof(struct hfs_bnode_desc,
> num_recs), node->num_recs);
> @@ -267,8 +276,16 @@ int hfs_brec_remove(struct hfs_find_data *fd)
> =C2=A0	hfs_bnode_write_u16(node, end_off, 0);
> =C2=A0
> =C2=A0	hfs_bnode_dump(node);
> -	if (!fd->record)
> +	if (!fd->record) {
> +		/*
> +		 * The record is already removed; propagating an
> error here
> +		 * would make callers skip cleanup (e.g. updating
> dir->i_size
> +		 * or removing the thread record). Leaving the old
> parent key
> +		 * is safe because it remains smaller than all keys
> left in
> +		 * this node, so lookups still reach it.
> +		 */
> =C2=A0		hfs_brec_update_parent(fd);
> +	}

Good, thanks for the comment.

> =C2=A0	return 0;
> =C2=A0}
> =C2=A0
> @@ -419,9 +436,15 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0	parent =3D hfs_bnode_find(tree, node->parent);
> =C2=A0	if (IS_ERR(parent))
> =C2=A0		return PTR_ERR(parent);
> -	__hfs_brec_find(parent, fd);
> -	if (fd->record < 0)
> +	res =3D __hfs_brec_find(parent, fd);
> +	if (res && res !=3D -ENOENT) {
> +		hfs_bnode_put(parent);
> +		return res;
> +	}
> +	if (fd->record < 0) {
> +		hfs_bnode_put(parent);
> =C2=A0		return -ENOENT;
> +	}
> =C2=A0	hfs_bnode_dump(parent);
> =C2=A0	rec =3D fd->record;
> =C2=A0
> @@ -446,8 +469,11 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0			printk(KERN_DEBUG "splitting index
> node...\n");
> =C2=A0			fd->bnode =3D parent;
> =C2=A0			new_node =3D hfs_bnode_split(fd);
> -			if (IS_ERR(new_node))
> +			if (IS_ERR(new_node)) {
> +				hfs_bnode_put(parent);
> +				fd->bnode =3D node;
> =C2=A0				return PTR_ERR(new_node);
> +			}
> =C2=A0			parent =3D fd->bnode;
> =C2=A0			rec =3D fd->record;
> =C2=A0			rec_off =3D tree->node_size - (rec + 2) * 2;
> @@ -474,6 +500,7 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0	hfs_bnode_dump(parent);
> =C2=A0
> =C2=A0	hfs_bnode_put(node);
> +	fd->bnode =3D parent;
> =C2=A0	node =3D parent;
> =C2=A0
> =C2=A0	if (new_node) {
> @@ -508,9 +535,12 @@ static int hfs_brec_update_parent(struct
> hfs_find_data *fd)
> =C2=A0			fd->bnode =3D node;
> =C2=A0			return res;
> =C2=A0		}
> -		hfs_brec_insert(fd, &cnid, sizeof(cnid));
> +		res =3D hfs_brec_insert(fd, &cnid, sizeof(cnid));
> =C2=A0		hfs_bnode_put(fd->bnode);
> =C2=A0		hfs_bnode_put(new_node);
> +		fd->bnode =3D node;
> +		if (res)
> +			return res;
> =C2=A0
> =C2=A0		if (!rec) {
> =C2=A0			if (new_node =3D=3D node)

I tested v2 on top of your HFS v2 in a KASAN/lockdep VM. I used
test-only module parameters, created 300 files on a fresh HFS volume,
and removed them in order. One parameter makes hfs_brec_update_parent()
fail once, in the same four modes as for v1. The other makes the search
in the parent fail once after hfs_brec_remove() unlinks an empty node:
with -EINVAL (mode 1), or with no predecessor found (mode 2).

(1) hfs_brec_update_parent() fails, with v2: all four modes pass. No rm
fails, no oops, no leak, fsck is OK, and the volume mounts again.
Without your patch, these modes gave a corrupted parent node, a leaked
parent and the kernel BUG in hfs_bnode_put().
(2) Search in the parent after the unlink fails, without your patch:
mode 1: the wrong record is removed from the parent. fsck reports
"Invalid record count", the volume cannot be mounted anymore, and the
kernel reports "invalid offset" and "inconsistency in B*Tree" many
times.
mode 2: the kernel reports "invalid offset" for the parent node.
(3) Search in the parent after the unlink fails, with v2: one rm fails
with EINVAL (mode 1) or ENOENT (mode 2), without an oops. fsck reports
"Invalid sibling link", because the unlinked node still has its index
record, and ls reports "walked past end of dir", because the directory
valence was not decremented. The volume still mounts. This is expected,
since the B-tree was already inconsistent at that point.

xfstests -g quick on HFS shows no new failures: 10 tests failed, all of
them known failures from the baseline. There are no new KASAN or
lockdep reports.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>
Tested-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.
