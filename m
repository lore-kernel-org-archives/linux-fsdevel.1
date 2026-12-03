Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796293020;
	b=4pfvihWrGMtrmd6j/f3d+6tbS/iuBpgrew6/r07rMo/wusH2h3ty2pxFpRIyEDH5/7ZP
	 T+mBoqH6NZkA6E6y0vFeHV5iNkknFEqmPw6PTTzPPuffWIT8UgXS7ICatYYg+tkfZ/mul
	 tqPcZghiJU2EjIbnYMM3K7rgi3RrHZa/g1xx5T0yg7b/3HUqbNzUAbj2PPi+y1d3IliQx
	 EIbI/Alh8xjFAvof37Z32T4Uscpq3wO75snfsgudUK1BXrA0YS0Deb8D0iZVAq84X5x9w
	 c40F6WWPZSDq1eetyaSnvQrnsP0ZJYwyYIqDULkB3P/YI5k+OnmTuGXzlGVmHhEi7XQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=pT86BNdm0YNwmnBHWAEZehGK5AcR+0+J87lW7o900Os=;
	b=Gq7ZgS2qHNeQ0Y8eXVDi466xyLAXjAA8rPBlb04Sa/NwQsjWFIR+22mUo+r9Rx9iWIFs
	 5Bpy+7BmM5tdTbL4K5GTcnPJlXcCMrnSahwIbHQTAQlXF63nOYuhanZI1Pu14bPGTUpmk
	 LOCvVYZPisXXn3sHH7paOH3lq2keZnasrtNGkNF5mMgxpoTeJKADnuMJN6LsGFwWZZMjy
	 0VGUhSRXqz4jdoDDXz0RHeFhhXDDq0auQEvdBrLTcRb2vmYVpGesLX1eDZXI8RFmNOq3/
	 rOWizXCPjuCuyHvLLerRGkDNPLdeMIYvid3DiRr4ojiilvEHf4P6dOyUTY5+KqyyvLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JzsS12Nt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA23F606A32C
	for <linux-fsdevel@vger.kernel.org>; Thu,  3 Dec 2026 10:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA23F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JzsS12Nt
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so16259975a12.3
        for <linux-fsdevel@vger.kernel.org>; Thu, 03 Dec 2026 02:16:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796293018; cv=none;
        d=google.com; s=arc-20260327;
        b=oSYIbV9CjuE9aJm2sqG25kBQwEWMjaXXbvk5cfbjYe/uq5Iyh59+29GsGX5y2gcjt4
         fTd2WvQuPUjDpdPicOMep8NEPnlV5oR8bSJM1MAWy3BZC0LSXp4v0bLAD7BOZqGILAcV
         4ery0j5I0noiJmjnXY9/re2JjA5sZIyb0Vah4t/U1P/yV9FVskiBpI6DYmB46f5nRBcl
         luNjgcY3eY/C3Y+w2OnXf21Hk1J3dYtLmP29nXGuolxmx71o5ubnWKbPtOVEQToHD3gV
         3UJhtxy9Eenf7RfvamgUV1uwnTGmSEdb5W+vRLI3x+0NUiVaSpOoSj2fyf9+/Wqhdf9F
         IMRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=pT86BNdm0YNwmnBHWAEZehGK5AcR+0+J87lW7o900Os=;
        fh=QsCLqrB7bNPP6We2Nwws6M8b6gnGH5CSowvJm4QjV1s=;
        b=Vo+cYtFksh3ky5GEQBA+XcCgIyyd9/zUnydCrYyzTUQ0LVdUKSS4cd2tzo9NEpj+rq
         YUMzWnVnTp5qd1dbRepoqrQR8nqFLZRuo3SsGW/OlqzQIcUg7RrBLGtwW2ZjDkYx+Zz3
         KF9lqKnbzLu7EKWeRQ69k4UZRaWFxNf3eRda7yt15k0EvWA87O9pxK3p6sAeV1HrFLwx
         IPmj0IF4ql8yxG8YGeTb/Sb8C4eCm3pDb1zpFd8gDMndjd8p13enMakjx44/VV6OyOSl
         zxdiYzwaScRjfPhvWVF3n0v5Wk1T+qf8JhJhHRyNJCVdEtmz7yp3ugyZBXEW7+z2hH0B
         Ts5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796293018; x=1796897818; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pT86BNdm0YNwmnBHWAEZehGK5AcR+0+J87lW7o900Os=;
        b=JzsS12NtI2BeznCKKlN3uAopbt6toarEbSAjISp73escvyLs4OtS2mhhVMi5i9Qgo0
         Pwvw/tKgQABuvqVp2mIbo+jKzOPSFjAUteqWQXQXlD5YmGj65jjSygJdr7ioNQ3i3Kd7
         9XsFG0ziWAV+AyYhed5kiJfGNdBdmNDjwOWG0M2er4F6PRzx36Y4gbEG+oMYi6MB31XW
         letPWEaKgBrNAB6NOVPOvfiSBtN/PC/V3ei4+aOD2ao7z3SbtnGdagZiBpkotvdmdDA1
         fYfsW7cowxvwqHISJTsqzAe9on/2SvWPfaAtRa4QRM1da32/MDMm5e6honO9AAKwJgKX
         HFIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293018; x=1796897818;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pT86BNdm0YNwmnBHWAEZehGK5AcR+0+J87lW7o900Os=;
        b=Lc7fluACLotDwcs7LzWek98m+hE8q1wlUJ6LiH9WHCaEBXnpNqLFBN3KAkREo6zB9K
         gzzVOsr24eH1mJWJlIpWeKwD/K3MFWq/YU22CAaclzZBtaQ3vfc6sBlSJQcAS0yOZFKB
         /qKoH5sHUPw3VJlgV1LZ2llHZmNV4m1lLfELi0NhDRUspp8oLab+UkWdDb/wf09uvrWu
         LcGIOErdZEwrlkvxMU+cfwT9/QuQ/rmYlP36IF5MBCOM922GwILYcGfMpq7oNjcfa51Z
         d2jv8WeayAjwgPeAIGbZZKHRnl5MtMUH0UGZt3f+RpNXV8Lve318PPKRjYFQwP/hAOQ2
         RtLg==
X-Forwarded-Encrypted: i=1; AL+hErHID5f1USzvdBxch4i5re+YO4+T0BKVVQp1CsTggkkkfVjNVvKKXvilQE8WciLw3a8IX3g4SAtaa+krMLwm@vger.kernel.org
X-Gm-Message-State: APuU4Z93xexgtHWijgHyzq5hb33jX3d5qwPxDxTiGgz0FqVACOkTZRNS
	QNLpRDoXpd6GpGzVX08gLEvImD46n/4cWknIJaFnDMZz1F/C1PbpYfdshtVPDLn73XQ7gYZ5XHM
	Mcjfq0udQ+s6/LTo+wMrZ0WaK6yuHROo=
X-Gm-Gg: AZFdTZd7W07ALzFhLYn8no2qKdreP/f6o3eV/7E0e9t2kmOatqQy0/3UB/21uhou6mx
	UJH+Tvi8cqF89hvsXy10CfR4eQ4XnxwTAExuRMvOTl6+wyN7s1mNA+ogT0ATy/ufYp+TuZF3Qbw
	uv7+y/ocSaJMD0TV7iZVDdicIEmIl3CzqBE8onh2cN27q8wHeqaNlkRy8rub90VbLhhFV6CpQ84
	A4DgrN9jWGAmjMo6+KjJi60+o0Tu0ZAF3tZxNvB/PzJd6hX4B9QLNNCWhXrDK6ybApBmR1Y/csI
	N0WQt0wT4iut0ar3RLBTzH5clDkHWmvmXzUB50WKbN3RwtONnUCb8aaQc/7taprt087BTgvy4LO
	ilnBAiUjAlmvBjtU2dg8AEv/qFKp4pECoQ6ATOFbkvGzgjMP2ZYN0vmQEF/q/w5wdIzbL9A==
X-Received: by 2002:a05:6402:42c8:b0:6ba:c8d4:1cad with SMTP id
 4fb4d7f45d1cf-6bac8d41d4fmr23764566a12.15.1796293018090; Thu, 03 Dec 2026
 02:16:58 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203020416.3569911-1-dmnk@google.com> <e983d54f-bb4e-44ad-8aff-eb2c350082a6@kernel.org>
 <axEy7hfKP7glNo9X@gremlin>
In-Reply-To: <axEy7hfKP7glNo9X@gremlin>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 11:16:45 +0100
X-Gm-Features: Aa3M54pPzmZtDly33E3lLBQ4KzKRGEwEaY_ZdApWEy-xodIpAVj0YRVOlH1F3Uk
Message-ID: <CAOQ4uxgYLa1=HB2kM9L_6eMNARrqp53eRZ4=m+kJdgYbw3ObKQ@mail.gmail.com>
Subject: Re: [PATCH] backing-file: enforce write seals and writable mapping in mmap
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>
Cc: Dominik Maier <dmnk@google.com>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, "Liam R . Howlett" <liam@infradead.org>, 
	linux-fsdevel@vger.kernel.org, linux-unionfs@vger.kernel.org, 
	linux-mm@kvack.org, dmnk+artist@google.com
Content-Type: multipart/mixed; boundary="00000000000041c8800661b80fee"

--00000000000041c8800661b80fee
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 10:16=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> On Thu, Dec 03, 2026 at 09:33:34AM +0100, David Hildenbrand (Arm) wrote:
> > On 12/3/26 03:04, Dominik Maier wrote:
> > > do_mmap() and mmap_region() check memfd write seals, FMODE_WRITE, and
> > > mapping_map_writable() on the outer file before calling ->mmap(). Whe=
n
> > > backing_file_mmap() switches vma->vm_file onto a backing file,
> >
> > Ehm, what?
> >
> > Lorenzo am I daydreaming or is that completely shaky?
>
> Yeah sorry Dominik, this is making changes to core incorrectly, mixing an=
d
> matching a bunch of things.
>
> The problem does seem genuine and local claude confirms that, but it need=
s a
> significant rework.
>
> Given workload the simplest thing is for me to take this over and address=
 all

Lorenzo,

Do feel free to address anything you feel like in mm, but fwiw,
I believe the simplest thing is to not allow this from the start.
Dominic, please verify the attached patch.

Note that Christian has already queued a similar patch for banning
pseudo fs passthrough files [1].

Miklos, do you concur?

Thanks,
Amir.

P.S. I intentionally placed the gate outside the S_IFMT switch
to future-proof non-regular passthrough file types.

[1] https://lore.kernel.org/linux-fsdevel/20261110-work-loop-pseudo-v1-38-4=
c998976c6c7@kernel.org/

--00000000000041c8800661b80fee
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0001-fuse-refuse-kernel-internal-files-as-passthrough-backing.patch"
Content-Disposition: attachment; 
	filename="0001-fuse-refuse-kernel-internal-files-as-passthrough-backing.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mx7dvrnc0>
X-Attachment-Id: f_mx7dvrnc0

RnJvbTogQW1pciBHb2xkc3RlaW4gPGFtaXI3M2lsQGdtYWlsLmNvbT4KU3ViamVjdDogW1BBVENI
XSBmdXNlOiByZWZ1c2Uga2VybmVsLWludGVybmFsIGZpbGVzIGFzIHBhc3N0aHJvdWdoIGJhY2tp
bmcgZmlsZXMKClRoZSBmdXNlIHNlcnZlciBjYW4gcmVnaXN0ZXIgYSByZWd1bGFyIGZpbGUgb24g
YSBmaWxlc3lzdGVtIHRoYXQgb25seSB0aGUKa2VybmVsIG1vdW50cywgc3VjaCBhcyBhIG1lbWZk
LCBhcyBhIGJhY2tpbmcgZmlsZS4gU3VjaCBmaWxlcyB3ZXJlIG5ldmVyCm1lYW50IHRvIGJlIHBh
c3N0aHJvdWdoIGJhY2tpbmcgZmlsZXMsIGFuZCBzb21lIGNvbWUgd2l0aCBzZW1hbnRpY3Mgb2YK
dGhlaXIgb3duLCBzdWNoIGFzIG1lbWZkIHNlYWxzLCB3aGljaCBwYXNzdGhyb3VnaCBkb2VzIG5v
dCByZXNwZWN0LgoKUmVmdXNlIGZpbGVzIG9uIGZpbGVzeXN0ZW1zIG1vdW50ZWQgd2l0aCBTQl9L
RVJOTU9VTlQsIGFzIGlzIGRvbmUgZm9yCmZpbGVzIG9uIHBzZXVkbyBmaWxlc3lzdGVtcy4KCkEg
ZnVzZSBzZXJ2ZXIgdGhhdCB3YW50cyB0byBrZWVwIHRoZSBkYXRhIG9mIGl0cyBiYWNraW5nIGZp
bGVzIGluIG1lbW9yeQpjYW4gY3JlYXRlIHRoZW0gd2l0aCBPX1RNUEZJTEUgb24gYSB0bXBmcyB0
aGF0IGl0IG1vdW50cy4gU3VjaCBmaWxlcwpjYW5ub3QgYmUgc2VhbGVkLgoKRml4ZXM6IDQ0MzUw
MjU2YWI5NCAoImZ1c2U6IGltcGxlbWVudCBpb2N0bHMgdG8gbWFuYWdlIGJhY2tpbmcgZmlsZXMi
KQpDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwotLS0KIGZzL2Z1c2UvYmFja2luZy5jIHwgMyAr
KysKIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9mcy9mdXNl
L2JhY2tpbmcuYyBiL2ZzL2Z1c2UvYmFja2luZy5jCmluZGV4IDRlNGZiODEwZGRhYTguLjI4N2E0
YjZlMTg1MjYgMTAwNjQ0Ci0tLSBhL2ZzL2Z1c2UvYmFja2luZy5jCisrKyBiL2ZzL2Z1c2UvYmFj
a2luZy5jCkBAIC0xMzgsNiArMTM4LDkgQEAgc3RhdGljIGludCBmdXNlX2JhY2tpbmdfb3Blbl9m
aWxlKHN0cnVjdCBmdXNlX2Nvbm4gKmZjLCBzdHJ1Y3QgZnVzZV9iYWNraW5nICpmYiwKIAlzdHJ1
Y3QgZGF4X2RldmljZSAqZGF4ZGV2OwogCWludCBlcnI7CiAKKwlpZiAoaW5vZGUtPmlfc2ItPnNf
ZmxhZ3MgJiBTQl9LRVJOTU9VTlQpCisJCXJldHVybiAtRUlOVkFMOworCiAJc3dpdGNoIChpbm9k
ZS0+aV9tb2RlICYgU19JRk1UKSB7CiAJY2FzZSBTX0lGUkVHOgogCQkvKiBUT0RPOiByZWxheCBD
QVBfU1lTX0FETUlOIG9uY2UgYmFja2luZyBmaWxlcyBhcmUgdmlzaWJsZSB0byBsc29mICovCg==
--00000000000041c8800661b80fee--
