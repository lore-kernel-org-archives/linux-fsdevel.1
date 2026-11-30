Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068068;
	b=D+/wMJixFEfrU/6rD93WFCgGBGlaA0F8mKiYh4hwzDWW/kJFJdT0yfbzi0AWdMQZUd86
	 IKTsL4UyAAlu4KxBu0J/yBcX5rP5D/Js77xCZ3apsxsrLS6LniRMcuqyNtoQMjRzPS+PZ
	 ZPwTOWnHpLKzsvzZwYLgLJe957ng06u4+U1p7mXqqIA93iU0LvCZ7ajfwhoZcSphECA8o
	 S36pbKMtg3SnToRu5Tgx6+dGmdJj3W/sLo+xJEyRL9fG3EKv75JNn8BxeOMhLWgNwKyPC
	 HiSrNhTRxQsGridixYDSTqNrjRuTOUsLCcWfg4yr5JU0kh7xTeElTsvlmz8o6ybGBkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=ys15q5BQIdLazlpegAK4OuhsIFpp7DTpgIXblIZUNYE=;
	b=AZBeYUzRh9ZSyh0bBfrw8a6VkK8VGJB2nMoXZbdYfuV2KNmFtnYhNr8IHFzvXhDEz564
	 cJYA+4uX5HmNoF1SChtaACr8Tp9qht+cmSmc3chH6dgP5YEVpi/GdPs1sfnQoaXw/UcfT
	 HslOI4k+xprEsv0Gp1oWlDs13wKqyGWBBrGuLZ4nilCI3C3WkX6+zPmF7vVbq4WunqJPA
	 GkGM7ODoPCYabAzZ4VwzCzHpcE7olvDosiJEF6Y9BjzDsgg/Di03V7SzSpRnowpP6Zc0p
	 CuIVkRs+9tJkzx1Ri/C8ktVE9ktII0QNRXfky7PZeRIo4SJWZ/Y3YKw1cfF66vqIKoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=I6NgcqGn;
	arc=none smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 303F9606A325
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 19:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 303F9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=I6NgcqGn
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67db763cec7so11110317d50.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 11:47:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796068067; x=1796672867; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ys15q5BQIdLazlpegAK4OuhsIFpp7DTpgIXblIZUNYE=;
        b=I6NgcqGns8ygEKzt5C9dq/Sp9fYT2of7/wy8ObM3aq6JpJhWJPFjWz7I8j7gAsTBTa
         TIpyMMBTwQCgIfGp01Kn9vXgH4yISn9h5Fd1sombSOceNN6MK+fXlDVuAnvJS/WVOTgL
         s1F8sBfTlWGYzI9ItxPRxBqyQKk+Gccj8ApnuWUgNq1hHOB+AXdUzxguuzTnA8P3a1+B
         ZHqMo/3SMupCy8iaD17j/j2W+ktnkPW5+jCmfAIj2GMi1ku2Sb4VpfQVwNWZZSpaLsq8
         0emkAaZ7fIiz02c4KbcWzBmLRJsGFTwQBPg1GObxOlysFXzUt+lCGVIPKcfbn+Lyk3Pn
         z0qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068067; x=1796672867;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ys15q5BQIdLazlpegAK4OuhsIFpp7DTpgIXblIZUNYE=;
        b=gz039NlmJFtIWJEK92FtJiG9O1C0GQPOCohpPEsjq2yGb7z6AnLr+NCKV1DkFEzLit
         bi4e9sumqZdSQrR/+FL90A9HIBxZ+nwotrTmmD7LkDmk7VZSdjpskMAhNkf4x+Q6kcaL
         a9sDfzBqDZgViaFTbXBep6cUdZrD1YWnThY8PY99ohQbh9v9miFM5YYiAN4F/EVMCWzY
         NGfo+R3hoNvsGxOJmBaPuw0DMtdJrdG8EhQf03+bCF/2OGzLQJD8uS0UM2GpyARvOJS8
         1WME9MYYwyXo6HJjKbcQOUGT8xZqSt3sery9a8ogW2r9zMzd2NWxFVDNEfZIXR+srf8d
         Yf7Q==
X-Forwarded-Encrypted: i=1; AL+hErF0tjbWGNEs+Goi4+twYZRKg8m7npkuA2tGNKxwrrGUGJhMVqJMLXu2EBw8LhUle1+oOutuM6kxgljUwQ4q@vger.kernel.org
X-Gm-Message-State: APuU4Z/YH/eLefEyEhJJ94RFMEOD8nXBDKx416wQCkXaz2g5MiZxlyHx
	PiUVEXqJk66Rym2u6RF515LawJCjweT7+mKN9uLiNPH0N9tB8L7IYS42AXZy5BiZ5+A=
X-Gm-Gg: AZFdTZdfmlOKAmJHHGwEEyIBhElVepYxOStreUe0NuPdSTzrPcoVQ+spZ+KvlKEQCE6
	Ol7ygB9qASRGHSm8euAyuV3A/zAfnqBA3L/P1IH59qFZt+30gy0C8O4fHdnmw+s20JiKg5lpVHN
	iwp5fvY99Jiel15r0nY7yOQ5Nqj8jwsENj40nsEyyYmNh7LBbitKhZbitId0jEMtc1KxdCB7Bvf
	Bv96jZKdPoL7C7NUqSvXFn5CqvK/gC9AqCTmsDIVg84CzoTIUdBPX127KdU8Lmwj9wvtNzWm7c1
	LywY4MhxnR1zF9miQQvBPg3QYfg1F2gRJMl4PkNG4ec7A05U6cCEomN4qeWmmyvDPeH3RNBQ0YS
	2XC05VOq1lUtAO8qkLJZc7NWzCrgL3I+hRBfvHjjBTXZ93vMcK42I8MzIciS6MNPGBRcTDnjkuu
	U8TJ+/Bd2MYVjzPOINI789c1Gw3ZOY6Uio5SoFPxThEe3XEh0xafHTj6PwkDi6J9VBSQodolp0Z
	KakBnEPnLaSW9+KqiCjpF5rBuIUCEq4XNXgKEOYNr6ctSZiWlPzuSsoUt8KkUlc1wOk0YgnFiEm
	6XrGaDXqXq55g6UQ0lf7F3qFprEyuqTAbneK8mtxezA2wTpACXBupTe2kgU1b2A0VLL/PwRnhJd
	+WkciicwxSo1uc7qmdXPwJYGdFIvOkzw3WY+Gi96XHSlki3Yo6y5Os68+jChp8106reqVguE=
X-Received: by 2002:a05:690e:440d:b0:67d:bb89:acd6 with SMTP id 956f58d0204a3-67df447a9damr7708196d50.69.1796068067093;
        Mon, 30 Nov 2026 11:47:47 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:2180:2437:3f85:6ff6])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33a1cddsm15850082d50.18.2026.11.30.11.47.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:47:46 -0800 (PST)
Message-ID: <fcb208044e60bbeb29eb8a6f7eeb137fd83227b0.camel@dubeyko.com>
Subject: Re: [PATCH] hfs: reject empty nodes in forward record traversal
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Shawn Shao <shawnq1@163.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, Yangtao Li
	 <frank.li@vivo.com>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 30 Nov 2026 11:47:45 -0800
In-Reply-To: <20261130065609.2165939-1-shawnq1@163.com>
References: <20261130065609.2165939-1-shawnq1@163.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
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

On Mon, 2026-11-30 at 06:56 +0000, Shawn Shao wrote:
> Hello,
>=20
> A malformed classic HFS catalog can contain an empty leaf whose
> `next`
> link points to itself.=C2=A0 When `getdents64()` advances from the root
> folder-thread record to that leaf, `hfs_brec_goto()` subtracts zero
> records and repeats the transition indefinitely.=C2=A0 The task stays in
> kernel context with the catalog B-tree lock held and does not exit
> after
> `SIGKILL`.
>=20
> The image mounts read-only.=C2=A0 The issue requires a privileged mount o=
f
> an
> attacker-supplied HFS image and causes a local availability denial of
> service.=C2=A0 It does not demonstrate memory corruption, information
> disclosure, or privilege escalation.
>=20
> On the patched kernel, the first `getdents64()` returns the 48 bytes
> for
> `.` and `..`; the next call returns `-EIO` promptly.=C2=A0 The close
> control,
> which changes only the empty leaf's `next` field from 2 to 0, returns
> the
> dot entries and exits normally.

Frankly speaking, I cannot connect the commit message explanation and
the fix itself. It sounds confusing.

>=20
> A related public report discusses malformed records in the separate
> HFS+ driver and its unlink/writeback path.=C2=A0 This reproducer is in th=
e
> classic HFS driver and the `readdir` path:
> https://lkml.iu.edu/2606.3/02410.html
>=20
> Tested source revision:
> HEAD commit:=C2=A0=C2=A0=C2=A0 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
> source version: Linux 7.4.0-rc4
> compiler:=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 gcc 11.4.0, GNU ld 2.38
> QEMU:=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 6.2.0, =
x86-64 TCG
>=20
> Vulnerable console output:
> https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe=
16/raw/a1b616ee6d82742ae58cfe2ec23405550f49e257/vulnerable-cycle-console.tx=
t
> Control console output:
> https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe=
16/raw/066ea9864657394d6d6e728c68ccd3315ffc088a/vulnerable-control-console.=
txt
> Patched console output:
> https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe=
16/raw/948aa7bd9c9a9a4b3964bfd1fab61544b6a3f401/fixed-two-call-console.txt
> Kernel config:
> https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe=
16/raw/664d72f164fe325e8cc97119c3d592692e9c3357/kernel-config.txt
> Reproducer:
> https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe=
16/raw/cca14b4b603fe8b0f12e72d2819f4bc02ff7be80/poc.c
> Image builder:
> https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe=
16/raw/b858d02dc8c97a5b324771bd134f1c0b2603b3c2/make_image.py
> Init script:
> https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe=
16/raw/b7dd3708e4a4b753e9de8941b4b2d1ce38afd934/init
> Initramfs builder:
> https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe=
16/raw/fb2c2fb32fac59b77f7bb3ee9c23fe0d02ebb097/build_initramfs.sh
> QEMU runner:
> https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe=
16/raw/44e5decf5788b8e73da0fe4d01cf70f41f6289b2/run_qemu.sh
> Fixed-kernel check:
> https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe=
16/raw/18041ca2ebe658179b5de4e97e6e0d62c4ed75d6/fixed-check.c
> Patch file:
> https://gist.githubusercontent.com/shaos26/06dc92e4840aef9766cd82b8c644fe=
16/raw/80c76dd1dea20d6ed3f8c67d2e64ec042e880535/fix.patch
>=20
> The Gist also contains the fixed-kernel positive and control logs.=C2=A0
> To
> reproduce, run:
>=20
> =C2=A0=C2=A0=C2=A0 work=3D$(mktemp -d /tmp/hfs-leaf.XXXXXX)
> =C2=A0=C2=A0=C2=A0 cd "$work"
> =C2=A0=C2=A0=C2=A0 gist_id=3D06dc92e4840aef9766cd82b8c644fe16
> =C2=A0=C2=A0=C2=A0 gist_revision=3De7630526685aa318b25a981ea5044014607f15=
21
> =C2=A0=C2=A0=C2=A0 gist_base=3Dhttps://gist.githubusercontent.com/shaos26
> =C2=A0=C2=A0=C2=A0 gist=3D$gist_base/$gist_id/raw/$gist_revision
> =C2=A0=C2=A0=C2=A0 for file in kernel-config.txt poc.c fixed-check.c make=
_image.py \
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 init build_initramfs.sh run_qe=
mu.sh fix.patch; do
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 curl -fL "$gist/$file" -o "$fi=
le"
> =C2=A0=C2=A0=C2=A0 done
> =C2=A0=C2=A0=C2=A0 git clone \
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0
> https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
> =C2=A0=C2=A0=C2=A0 cd linux
> =C2=A0=C2=A0=C2=A0 git checkout 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
> =C2=A0=C2=A0=C2=A0 mkdir build
> =C2=A0=C2=A0=C2=A0 cp ../kernel-config.txt build/.config
> =C2=A0=C2=A0=C2=A0 make O=3Dbuild olddefconfig
> =C2=A0=C2=A0=C2=A0 make O=3Dbuild -j"$(nproc)" bzImage
> =C2=A0=C2=A0=C2=A0 cd ..
> =C2=A0=C2=A0=C2=A0 python3 make_image.py cycle.img cycle
> =C2=A0=C2=A0=C2=A0 python3 make_image.py control.img control
> =C2=A0=C2=A0=C2=A0 sh ./build_initramfs.sh "$PWD/rootfs" "$PWD/initramfs.=
cpio.gz"
> =C2=A0=C2=A0=C2=A0 sh ./run_qemu.sh linux/build/arch/x86/boot/bzImage \
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 initramfs.cpio.gz cycle.img cy=
cle.log
> =C2=A0=C2=A0=C2=A0 sh ./run_qemu.sh linux/build/arch/x86/boot/bzImage \
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 initramfs.cpio.gz control.img =
control.log
>=20
> To test the fix, run `git apply --check ../fix.patch` and `git apply
> ../fix.patch` from the Linux source directory, rebuild, then rerun
> the
> cycle image.=C2=A0 For the second-call check, build the initramfs with
> `POC_SRC=3D"$PWD/fixed-check.c"`.
>=20
> Reject an invalid record cursor before following the next leaf link:
>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Shawn Shao <shawnq1@163.com>
> ---
> =C2=A0fs/hfs/bfind.c | 5 +++++
> =C2=A01 file changed, 5 insertions(+)
>=20
> diff --git a/fs/hfs/bfind.c b/fs/hfs/bfind.c
> index d56e47bdc517d..c0af468651674 100644
> --- a/fs/hfs/bfind.c
> +++ b/fs/hfs/bfind.c
> @@ -211,6 +211,11 @@ int hfs_brec_goto(struct hfs_find_data *fd, int
> cnt)
> =C2=A0		fd->record -=3D cnt;
> =C2=A0	} else {
> =C2=A0		while (cnt >=3D bnode->num_recs - fd->record) {

We try to execute bnode->num_recs - fd->record already here. If the fd-
>record, bnode->num_recs, or cnt are incorrect, then we should not to
execute this check because we should have not correct condition check.
And we could have any of these values incorrect. It looks to me that we
need more precise refactoring of hfs_brec_goto().

> +			if (unlikely(fd->record >=3D bnode->num_recs))
> {
> +				res =3D -EIO;
> +				goto out;
> +			}

This check inside of the loop looks like not correct solution.

Thanks,
Slava.

> +
> =C2=A0			cnt -=3D bnode->num_recs - fd->record;
> =C2=A0			fd->record =3D 0;
> =C2=A0			idx =3D bnode->next;
