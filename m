Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797528199;
	b=Uyngwm8o3xaV3R1J6olYsMS44zW/IYXL5MxUMOgmTnwX1PNSpfyYCHLwAzApfIkTJSrr
	 trvIibx2Y1mTnUrTOPKb61J48TP+4qwHsFSBtZZ+dGCRB/sQu9pqRkuy9Euxw7GQ9itCg
	 4UqiF/3ihoMSaXenCHumkLA/JSc47GdIDzkEvAQV32zrTWixxYojhP8aUdpKDTBYNs9FK
	 BjxkCIxUtNvFaWmtTrWGUJXetEr6B+Eot1f8gM37dD3xotzItSrxWiQJSKmVimvhaf8M5
	 qsB/o9yWGnUil6DljJB5tM7p1naMhW4Yx00peFvbzdn6N9mYE8T2ZjWfTg8GqWiZuZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rdv7lzPUJX60V10LaS3ZJtaxrxHA+eVVRMKSsqau/kg=;
	b=w8uiZ2Hf48s0ZlWWxKduEqZwYoYj11tjDWEDE/7pAerTD5SfvkD8HVTGcVF2UbAiFa/z
	 onUVuixKYxber7HTxK3uwtLn740JhOe2pLr1JvtIeBIcSKQfPwE1zsos7n+Mv4Uzh9xpF
	 GiTFwaJ1Xf8kttInIYAe6ZkVIRKOLmTYh6dc5torTj1d62KMIrKCuiE/0KoXWfR3Prqtb
	 13yuTf7syCweW+p6kX/R7XzehQlgh7W4PIeYb1sJrAwL/t5HIKqu4L+41tSnpij3dRpjh
	 rrg0XGGBWayy8iAd4KPHNQltbFUadUyJ9KFx9+VblqpDGpTTsr7K7oqMP+MeBcOBc+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iWJNezbh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA857606A684
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 17:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA857606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iWJNezbh
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55e785b41fso157357566b.2
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 09:23:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797528197; cv=none;
        d=google.com; s=arc-20260327;
        b=YOPVhdMFuQNMKzTMwjpVRTIQkKKT3yyC0tlrnFxHs3GJWI5SCxhjrDpwl6moOPc5qN
         zBqrytccngxZd9Yd7P/d1GYg7jHqPOlhOcXX7lE3zG5yanNrPBOwm5V5YaycG13qMvtF
         nM6cLZKRZqrakm2I5f+DrNVWwMhkbfwyiqZdmHogPi44LYFmcmF9+baKqSKxIkgrwKls
         8ADKVay8jaMqVu9TDG+0uq0kAtHCV86PZyZ6+TVok1c7SI5jsu1lykwlXqCGhoOMrO/O
         3kjUhQR/HlAkzkZWMjfPiL3NkEDqaRUIzgYpES5CrWIQAStV0sdbgnwek+glQncO+PXq
         BIhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rdv7lzPUJX60V10LaS3ZJtaxrxHA+eVVRMKSsqau/kg=;
        fh=bzJ8gJArjUgV4Yq2XK/ulZYiWhWwtQTfdbUodZPCbNM=;
        b=Jqs9EkoEF4KP6Ps5klaBYtZRLAojMTRSh4Q91TzpQpkNSvR1SrMVaMir8Z7L9DEDnD
         DgLzZadz4K/I+Wq2pQuGAWDHzr/iThqYpgUvuxcNDDs4R1iUb3j1Ho7k+cAAULpCMVJ9
         2tiJEthPiCQ+/lKvLykNPLKAvcFpgMiedarzP7cjSiuXsvvhxwaUzuZZXC3JXD7OewSh
         mF9rUmc+xeTVyO7laAWbdSqPxAc9/ThiLM1P22p6o1ILlpBi7rthc171ltuPjcm2fIci
         OhzvOaTdVsuA9LC/Sfve7rcW6oHQPcUp/sG2ytUznnvgpeUEs93DXoPxZ5oRvxryHy8F
         RsJQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528197; x=1798132997; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rdv7lzPUJX60V10LaS3ZJtaxrxHA+eVVRMKSsqau/kg=;
        b=iWJNezbh0Q0PvA8zA2noJUwYbn8mRu8pLxW+NzjK0gXePThvq/ml1BZ6YmoAHjbexI
         qSGms+OTKbc5nEdXKa8q6UyrjBVP0uQYXSY2A9DhpHeh/WSeAtl4bNM5mj//zivXWSDb
         v57JnT10AEbfdS22ZQlt8CDCIibk9EB/PCiqMI1AS8yvFXGwfhRuEfESY3kzH9LNpJ4G
         DoDnpNnIT6HdDPjnTdBBeZpBJkFhy6ilpFGnk+4z9Sd77uIFpIXxi2eemWrxEHcUYzGE
         GisJepWoUX9+W+kw0UQ+GYWCVRKmAI5iUxDUH54XYeLQ4Z8vrs3Hpv9iUDNzHr6mttu8
         hpXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528197; x=1798132997;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rdv7lzPUJX60V10LaS3ZJtaxrxHA+eVVRMKSsqau/kg=;
        b=JJY3GAAybRx25prnrmcabF+D3YvKB7faTkTv2mfN/zbIpafLOoDy/INae2Z9yZ6AA/
         EkMVhd6y3JzJCJ4EZdhPVTXOmJ8Pmqk+NtaDK36x5rxvoWZpqDHs9WX+aVQqOiF/rLTl
         XMto38lUpoX2bhnYjM0IQLlIzIP0edlvNRqVriHg4g0lRCJWNG4YxlHGPDgpMfBWxhI5
         QaY9AlTJJGFbVP/8Pez8wLpT6DbD3QJ0MjZvoBiGM/AhTW70Ibb6YEHs1s8pzH+Mz2Cb
         jjd1ZNfwCt9FdOLZJoEWNM4gqTo2OHrzA/bpP+YFAZNDCH6ZLKUiRyWW7CZ0BaizYKBN
         z1sQ==
X-Forwarded-Encrypted: i=1; AL+hErFkPWFEK7Qm7HINnnwTdnnJfdoRaa/3mq0LF3l42Fg2tnYgqgR5rJZeOHDSi4CfDs7L0qtBzM+toafHsKb8@vger.kernel.org
X-Gm-Message-State: AB4q+uFT2wMgQipay0tgcgji0+Vng8ZUKUlj52rRI1KduHYI5N6V4PK9
	7XEyMNLjxv1bNfmVznw+iJWbaPAdBCd52q1DjK137oJOvkxeqjp1aNrj8OUGEGlGqahRe70FqAE
	67+V7fNnX+YubUGE9YcwjQHOzO1axeZo2n3Vfp5g=
X-Gm-Gg: AZFdTZcCBaBUTaBvMAdP5EdjHF5+BuQvW7mhQA+B8mdYm5tusXil7jPTbGj3Ut9XD6S
	UFgs1r94Uz6BxVH4yGdJp1Has4F4MatMn0jERsS6tdNz5r4r1UJl++yCfdeVgIW2i4Oo7y2HUpL
	r8fKAdVLBpROlEZsKJW8+TEoC0fa+NyMo8gdgah5VcX+xklxPP6SoI+FJ/kXv5fbgyemjvrFJIi
	WtLoCKB6vz8EjtuEUFT5lqXRw3b8z1fJjZ97iKsbGw0EXcrQL/E9C71d2nWGtNH4kQCb2nOa8Yl
	zPRCyp1oD/WfMjb3bM24togLLi67XYZFKy8V7Czd5wpCRJTuW+7UrelRbygg0k2HcrfSOGky3+Z
	pAkYSpMdPq53VPn2QyPjWcYjqAxidJkekFUuBOp/rs8FB3cp0QAbcF2OAv5TxIA8TG9bvV7O/1z
	RuxeY=
X-Received: by 2002:a17:907:6b05:b0:c56:af30:98f1 with SMTP id
 a640c23a62f3a-c56af30994fmr177234066b.14.1797528196912; Thu, 17 Dec 2026
 09:23:16 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217113808.16536-1-zakinko@snowrabbit.org>
 <39870f9de27903fdb6a6731ad691ba0e6e4ad33b.camel@kernel.org>
 <20261218-acl-reply-jlayton-1@snowrabbit.org> <CALWcw=EWkgPGdg2tAU9Egj=3XP8awv8G6jf-BsfGwUGkX3AUvA@mail.gmail.com>
 <7307fe2f-22b4-48cd-8e89-53cfb8110aef@app.fastmail.com>
In-Reply-To: <7307fe2f-22b4-48cd-8e89-53cfb8110aef@app.fastmail.com>
From: Takeshi Nishimura <takeshi.nishimura.linux@gmail.com>
Date: Thu, 17 Dec 2026 18:22:39 +0100
X-Gm-Features: Aa3M54o8MYEXXdCNmjKtWEDlDAj_wiFISJFag77vDPkmQznbyPKiAyZt8oTR-3Q
Message-ID: <CALWcw=FuF3h1dGqKZXmRU5QACzFxzTrt_9BjJdBhT3P66q7FCg@mail.gmail.com>
Subject: Re: [RFC PATCH 0/3] NFSv4 ACLs between filesystems and nfsd
To: Chuck Lever <cel@kernel.org>
Cc: Showta Ishizaki <zakinko@snowrabbit.org>, Jeff Layton <jlayton@kernel.org>, 
	linux-nfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, NeilBrown <neil@brown.name>, 
	Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>, 
	Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
	Andreas Gruenbacher <agruenba@redhat.com>, "J. Bruce Fields" <bfields@fieldses.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 6:17=E2=80=AFPM Chuck Lever <cel@kernel.org> wrote:
>
>
>
> On Thu, Dec 17, 2026, at 12:04 PM, Takeshi Nishimura wrote:
> > On Thu, Dec 17, 2026 at 5:41=E2=80=AFPM Showta Ishizaki <zakinko@snowra=
bbit.org> wrote:
> >>
> >> On Thu, 2026-12-17 at 14:46 +0000, Jeff Layton wrote:
> >> > It might be more palatable to do this with export_operations instead=
 of
> >> > inode_operations. This mainly be of interest to nfsd anyway.
> >>
> >> Thank you for reading it. For these three patches on their own, I thin=
k
> >> you are right: nfsd is the only caller, and an export operation would =
do.
> >>
> >> I went with inode operations because of what I would like to send afte=
r
> >> this. One part has the VFS present system.nfs4_acl and its dacl and sa=
cl
> >> siblings from the same operations, so a local nfs4_getfacl sees what a
> >> client sees. The other has setattr_prepare() ask the filesystem, rathe=
r
> >> than the owner check, whether a chmod or chown is allowed when its ACL
> >> says so. AFS-style directory ACLs are the case I have in front of me:
> >> there a writer of the directory may chmod a file it does not own. Both
> >> need the inode, not the export.
> >>
> >> If you would rather keep it to nfsd until those are worth discussing, =
I
> >> can rework this round around export_operations.
> >>
> >> > Quite a few sashiko comments on this, fwiw. You should probably have=
 a
> >> > look.
> >>
> >> Thanks, I am going through them. Some are real, the ACL cache on the
> >> client in particular, and I will fix those before the next posting.
> >>
> >> > The main question I have is what your use case is. What are you
> >> > planning to do with this?
> >> >
> >> > Are you reexporting NFS from a 3rd party server with nfsd and want t=
o
> >> > pass through native v4 ACLs? Or are you doing this to get access to
> >> > native v4 acls with an out-of-tree filesystem like ZFS?
> >>
> >> The second. What I want is ZFS with its native ACLs exported by nfsd,
>
> A similar mechanism has already been proposed:
>
> https://lore.kernel.org/linux-nfs/20260224192438.25351-1-snitzer@kernel.o=
rg/
>
> And NAK'd:
>
> https://lore.kernel.org/linux-nfs/abAb8NYJECfXkRLg@infradead.org/
>
> I don't necessarily agree that Linux NFSD is better off without an NFSv4
> ACL bypass, but a NAK is a NAK.
>
>
> > Please add Linux NTFS here too.
>
> Please do not add NTFS. As far as I am aware, Windows ACLs are not
> compatible with NFSv4 ACLs. Adding NTFS here would make this mechanism
> more complex and wouldn't fix the ACL rewriting needed to make that
> work anyway.

NFSv4 ACLs are based on WinNT ACLs, with intentional compatibility in
both directions.
SAMBA even has a NFSv4 ACL module which does SID2nfs_owner and
nfs_owner2SID translation and then passes the ACL through.
--=20
Internationalization&localization dev / =E5=A4=A7=E9=98=AA=E5=A4=A7=E5=AD=
=A6
Takeshi Nishimura <takeshi.nishimura.linux@gmail.com>
