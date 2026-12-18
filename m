Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797620229;
	b=C1pwrBSMVtaztTNWQJVTIWt6xYx4cS/czzt7+f3DYY0vZhH4L1G2afkUTfpP5U5SQeNB
	 gjSBXIyGTs2u8rQ3E/L5UnoP0G+EVd+q7/HVI9pZzIUhT/uP+5KT/KV5D+/3Tuvrs+LTa
	 pbHp2Q9WAo+lDcMvfUts2ipS2PSR0yAT9dGMXOVyGNNHD4ckF2LYR60B1moasfoRZ/DtR
	 uDDgNf4Hwt9rwJVmXQwSuWzPWcNhm1IyltzjKFq9CnE6BeX47y5fUzYIvYzGmI2+VNbgf
	 HlrzY/QGONeq8Ey5Q4eWzjrKLHl7qt577xjhLnPDqJ+ls3TzNBlFnLwxGBcESn2jbNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xc8hmqyyTSAwdfVY+nrqgaHUYin0IIwL5gdZjTRgO7Y=;
	b=0GvHr/QQvazwN//rqZUNckKsyYkl7P74Hi4ee6oGX8Dd3ZSKs68lo+0pWYu7M2j5+Nsp
	 RmcXpR/ep6/IPCkHJqTMOmW/wD9OFcxjKsdLNz4y9GwJ3pFROikKGqkFfbaAWT2n43vMI
	 IuYKtVSljLVoi/xUM98x+R+8iQHBh48NYRggYc1IVTwQ+E7PXKEACshO4vLJbzpkW3I+E
	 db2BYAXaDE76noNNkgOcBtHCd9Fqa5wTP/GMXzGhUAmCe9Un3ryoThxrfhQng0gOigfyR
	 g+DLXgsxkdI33GY1iziHbTwRKwc9cgREq73jRwauuXVTujgI5sAbpII/qoh0biZBrBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eourzh+j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B386606A698
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 18:57:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B386606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eourzh+j
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7cc2bb73cd9so759602137.3
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 10:57:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797620228; cv=none;
        d=google.com; s=arc-20260327;
        b=kY23uFhB0J/bWcEqDpc8/g11FfqhlpLuO02xPm9F1ghXk7yaK5IbgktvtMxLg4Wbog
         CwfDDdYTXRtw0fdJl6iNzGsd1dvwK3NevDoLqBHUKwJDCC2DmHwnYHFEHt+A8PPNSTbq
         ztHpgdGVIHG5ELapsGRHiFoMO2jIgKYkZV/yUo/p3JOVfHX0rMh90Fub9q/9aiNVEvNr
         SROdONgm1MMyVxmF1cJHLa1X1MDmbFbyie7eLdV9tpmovpv/jhFXoyCAGZ6JPGhQ948Q
         rv6qvDa0B+t5/IsC9Yqr/DHYTokDWdDxUpAvA04NJ9C/iD+yRAAvvl42S5MRyOxw+i1h
         8dfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xc8hmqyyTSAwdfVY+nrqgaHUYin0IIwL5gdZjTRgO7Y=;
        fh=o0A2Z1ZT0QxtaaBMYIOo9fDJwxHWudUknoIzJdqgK3s=;
        b=j2aLaGPk2JDkC7/q3c0J3a2WWVrCWhZ/oS3/YSo6nH81WYpuQ2oGiqCr5UyXlq3J92
         Io1hsfNctDZLxkO0em61rgpItJx+KG7/WC9zE64qtOInDU9uwKf6bHOGhhZQ0LqYvssL
         ZZHQsXDFKQQimolQ8GgXwVNnus+EQB2Ux20OzaXGliHmQIk/cas4CPZ0DslHdyKz30Fa
         LeCfDYlWe/vMJ8DAl+0nj3UZPkwdPq2qjmmD9Ky8Q24YGGmi7N6Y2DN4I+ppMxd+5mtV
         JpKFG3DNbxja6FFFepRH6HjHFcvaGPyRRIqh3yNrtfWpIhKJRI3gBSbZRN/Vce6dPUIl
         mthA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797620228; x=1798225028; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xc8hmqyyTSAwdfVY+nrqgaHUYin0IIwL5gdZjTRgO7Y=;
        b=Eourzh+jE/oBuJvfnZFmR9oB8ML8HKJ+VaPOm5NzPpH59tJQvxtwXIEbhkNXH/I9b5
         mvfznEWiQpY2BZFhF8IOfRteXookpDGv4M0kPMTKmXGeyiUF3BTZAgHhLdHzjsxJr5Go
         Qao47HMtqmW398cd1lfi7Fw9k05ox9Voh7SoB2idGe7M+4bYDvNecHKoSKQ1rQ49NBJ3
         Y9vzHXqDtgSvWjFsX7xJbEvGi1rP7rs3ZpJV1I4yUqMvJ7gFIB8qaMRTYGON3ru7ESEz
         svY6FrvyoOJRGFBT9+BU3ypeGvpFXIDhTIDkSKTuEhISVUZPNI+1gCxX4GDWzyQxuk8X
         wloA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620228; x=1798225028;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xc8hmqyyTSAwdfVY+nrqgaHUYin0IIwL5gdZjTRgO7Y=;
        b=bp3mpdvGyLBGzZQ5ofGZ3I56Y9LMon4twMqDOXF/nwGt77dU0EImCdGyydmXwGDSaa
         1GPaNlJyHHkem8zKogIrgQl3Sr85Kf0pSa4B/7TsrPOo6FrOgS6fouB9ilxASj9JaB9k
         uuFlehnvcsny6fzm85LvPZZLncvcDubjBMSdWrMkgrFWIO9ZVXVL5xfZvHjzz3hcVhoG
         Cwo/18VHCNi6esrfRWAjlAXiHNx8edhGnkH1cTrh1eP03H5qbYpMsmdCVPESNtNPUlbb
         wO9gZWlawvLQw6/BQjLzKWbQ+SvuUUfBydaQroTPD41dpruvpKLZYMJr8hV4mSuO8mvb
         5JlQ==
X-Forwarded-Encrypted: i=1; AL+hErGKDoNdlwgCkCQKzhAC5ZWPKejAx4bIWa3Lw15OGnDJGhKgs1JUuN5BV1CTFeb/RL3ANRWfty4UHjsKRjGd@vger.kernel.org
X-Gm-Message-State: AB4q+uG9GF90p8k3Ma6lLOpdXONeUIvZkMan9c68xKKwsBVPQqufg1fP
	tYbCM+T+Z8OlrzAoZ40LoFAwMmlpd6f2iAlXlEVINxtFZOQMCQ7ZyB59PcoM3WnLUSz32tST76g
	hfW4AnF42sLvTdEDHJRF3YBpia5Eef1I=
X-Gm-Gg: AZFdTZdIxcPUCHBjDM/MRXjZnlUiFsbC0vgUtHMQXPgeT8Y6FCKz1S3uXtlnf8h7slC
	mexmxntks3l140FALtBCRUVcicR4pX8IGVTWa07lcUVtVTCumZTOCKUZlEhBJIsGH2pE1gJTWx2
	Ce8LndQs3QaFUGGL09uXG0UezG8HtYD5ibJJzoctuMRy+6qaLpO/EkM6K3PXKAg04J33OtcsOz8
	hRLk7v6ur7RATisToS4WW5JuFVR1z2TcS4Mde+4gPgD5S3rfYDilswL3Zdvsc5R25TBTzdxkcQx
	F/zPB0ZyE+SflzWMIAIVcz4HvNqg3dnldd0tmur6ZaMQI/H4CCgAQL2KqJqijHMjpfgpKr4FDXj
	Ov3/pif8c2Uit6xkR1oEzqTqknvlI63rzISZUW7SU/bhcO9+YkjsbI06uZjd8JkmOnc3mLObKVO
	PbsL6AdicrQxfnhrs=
X-Received: by 2002:a05:6102:dd0:b0:7db:1c67:bd41 with SMTP id
 ada2fe7eead31-7dd6c1ea29dmr2970200137.25.1797620228365; Fri, 18 Dec 2026
 10:57:08 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAO=70tRTYb+MT-0Z_67isNB_pcH4kxuFTanaytiAKO=mnej9Zg@mail.gmail.com>
 <87y09mmz0r.fsf@trenco.lwn.net> <CAO=70tSh5+0iECwcrNyxwUJsNCMMVoUDERdpBt5DNsXLbsb+FA@mail.gmail.com>
In-Reply-To: <CAO=70tSh5+0iECwcrNyxwUJsNCMMVoUDERdpBt5DNsXLbsb+FA@mail.gmail.com>
From: Daniel <florindanielflorin2020@gmail.com>
Date: Fri, 18 Dec 2026 20:56:56 +0200
X-Gm-Features: Aa3M54pVr1w_p3FCFuhti20JT55roguPbXmC-oqDmQsRTf8He-2Z4Rs7v7ER6Xs
Message-ID: <CAO=70tROBJxdLCfBdOBWvLabqr3fVRgBxFVqZgQ4U76+9W5z=g@mail.gmail.com>
Subject: Re: [PATCH] docs: proc: Explain how overcommit_kbytes affects CommitLimit
To: Jonathan Corbet <corbet@lwn.net>
Cc: skhan@linuxfoundation.org, rdunlap@infradead.org, 
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

should be good

=C3=8En vin., 18 dec. 2026 la 20:56, Daniel
<florindanielflorin2020@gmail.com> a scris:
>
> From: Daniel <whatmanhere@gmail.com>
>
> The /proc/meminfo guide gives administrators only the ratio formula
> for CommitLimit. Setting vm.overcommit_kbytes clears vm.overcommit_ratio,
> so that formula yields just the size of swap.
>
> Document how vm_commit_limit() adds the fixed allowance to total swap
> and compare both settings on the same system.
>
> I reviewed this change. I found the issue, drafted the
> patch and commit message, and checked the example.
> Fixes: 49f0ce5f9232 ("mm: add overcommit_kbytes sysctl variable")
> Signed-off-by: Daniel whatmanhere@gmail.com
> ---
> The arithmetic was checked against mm/util.c and fs/proc/meminfo.c
> for 4, 16 and 64 KiB pages. No documentation build, runtime test or
> checkpatch.pl run was performed.
>
>  Documentation/filesystems/proc.rst | 26 +++++++++++++++-----------
>  1 file changed, 15 insertions(+), 11 deletions(-)
>
> --- a/Documentation/filesystems/proc.rst
> +++ b/Documentation/filesystems/proc.rst
> @@ -1219,23 +1219,27 @@ WritebackTmp
>                Always zero. Previously memory used by FUSE for temporary
>                writeback buffers.
>  CommitLimit
> -              Based on the overcommit ratio ('vm.overcommit_ratio'),
> -              this is the total amount of  memory currently available to
> -              be allocated on the system. This limit is only adhered to
> -              if strict overcommit accounting is enabled (mode 2 in
> -              'vm.overcommit_memory').
> +              The system-wide limit on committed address space. The kern=
el
> +              enforces this limit only in strict overcommit mode
> +              (``vm.overcommit_memory`` set to 2).
>
> -              The CommitLimit is calculated with the following formula::
> +              When ``vm.overcommit_kbytes`` is zero, the kernel uses
> +              ``vm.overcommit_ratio`` to calculate the limit in pages::
>
>                  CommitLimit =3D ([total RAM pages] - [total huge TLB pag=
es]) *
>                                 overcommit_ratio / 100 + [total swap page=
s]
>
> -              For example, on a system with 1G of physical RAM and 7G
> -              of swap with a `vm.overcommit_ratio` of 30 it would
> -              yield a CommitLimit of 7.3G.
> +              A nonzero ``vm.overcommit_kbytes`` replaces the percentage=
 of
> +              RAM with a fixed amount in KiB. The kernel rounds this amo=
unt
> +              down to whole pages before adding the total swap space.
> +
> +              For example, take a system with 8 GiB of RAM (including 2 =
GiB
> +              allocated to HugeTLB) and 1 GiB of swap. With
> +              ``vm.overcommit_ratio`` set to 50, the limit is 4 GiB.
> +              Setting ``vm.overcommit_kbytes`` to 2097152 (2 GiB) change=
s
> +              the limit to 3 GiB.
>
> -              For more details, see the memory overcommit documentation
> -              in mm/overcommit-accounting.
> +              See Documentation/mm/overcommit-accounting.rst.
>  Committed_AS
>                The amount of memory presently allocated on the system.
>                The committed memory is a sum of all of the memory which
>
> base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
>
> =C3=8En vin., 18 dec. 2026 la 16:41, Jonathan Corbet <corbet@lwn.net> a s=
cris:
> >
> > Daniel <florindanielflorin2020@gmail.com> writes:
> >
> > > The /proc/meminfo guide gives administrators only the ratio formula
> > > for CommitLimit. Setting vm.overcommit_kbytes clears vm.overcommit_ra=
tio,
> > > so that formula yields just the size of swap.
> > >
> > > Document how vm_commit_limit() adds the fixed allowance to total swap
> > > and compare both settings on the same system.
> > >
> > > I reviewed this change. I found the issue, drafted the
> > > patch and commit message, and checked the example.
> > > Fixes: 49f0ce5f9232 ("mm: add overcommit_kbytes sysctl variable")
> >
> > You did not provide a Signed-off-by line, though.
> >
> > jon
