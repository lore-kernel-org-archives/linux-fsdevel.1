Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797529709;
	b=HmKPuDeKduvcHEoXl9jOCUGrdEVSZ5UnVdPhlwLZzjQRRIfRbfFBORmCtbHIyXNzLuuZ
	 zIdC/lLfd0+mruOX49ygwy2exlg5+WeToCMuzxgbXRN6IPoU6Mu/+eeDMRk9ZQXgYE+9l
	 zqdXzLBzBN96ycN2W+ZaS3xpmquYBBYF7v0PiscBBNHgbHx3Tl5AX9PBqVPyVfi2YhR14
	 cP2mOr6kIPX8xqHZttnhp3zB7ZnHdeS/pCKwEPITxozBW6j/sXIqauGiiXVS7P7ttrT8g
	 sOcfeXSFt3nAEtO3Wc5umGhSJN6K23bWuN0kutI5k68oaPpgKEm4IF5JY6UIa9zGv4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IS8Ewvh/dMpLbSWCO51t5KYqgAUw7ZJNaWL2NH02O8U=;
	b=QP4BmWKijXNrKJrpFPnRgb8lMj+ocgq6x2t/lr6OPMK5mvYIfKnZt05+FDIV8oJk24Yc
	 egcRaWr5qPEU7GPX4XuV1T/yqbXee0Ky52+yHjkqXidIgSI84hutufHyMbwW3q92ITDtA
	 eB08CjnSJLs5jAXtKYkI1Kmm6JhxxqU+uB3R4SIt+M7nvZg2kz02I7ivg/lgb8MND86w7
	 U6eRpXY25RZnJEmHJfpOyL6wfwN9yoNn/0SY2P2v3+H4pvm6h0MzL+pVOclnpRxqbfz6q
	 /NWEq7qlFi2aSISxoG7EX8xBdoNrjglb6zaWciFVSzV9K7REeyzkeMmjs8gGyYQD6Vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xphZ5kDd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27BBC606A32E
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 17:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27BBC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xphZ5kDd
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55abbe80d3so174257866b.3
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 09:48:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797529707; cv=none;
        d=google.com; s=arc-20260327;
        b=CLpJloVKzD280arDj4BiUo0KkdGZgBH1CZ06SA98qcYfL0wzsmLCsAPZBdIbGlZY0w
         5espGGLt7mL8+zosYYM6JspbwAoi99vKqexvbhYMEA2pRbwVYN7+kSa0N1hoFEPQlhuN
         p9qvYL4ok/6IggLZbJrY7CingYMSB0+o9LIZ5iwyCnCiTK5weJHFHz7eGpnC3wbVBkOQ
         KNZAWBZWAGRUYLb+W7FWt2Bd6Qe0WBB6Y2OoZqtdE0r3LOKfjIgJzDsBexSvBGtwzapr
         HGm3rzWZvj8HGBX09/XM+CCKt4xauEp1r866k3ikeSuzO4UHrZZeK7ZyW/jntQhXUye6
         kC0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IS8Ewvh/dMpLbSWCO51t5KYqgAUw7ZJNaWL2NH02O8U=;
        fh=qlxue94LOptIxH40rxvec5WThl8kBu5AIyCqm5/V9IM=;
        b=Z3qEPVNZLUJJL1X1Suzh4XEXrVOXcbvXHmzGRjbKie46Yq1e69L9rN/RZcQPS3/7LV
         dkkuDkODLP9uqK+ERr/3/sr3jEjiPO+JlDZY3/QbNcxqSaFZVrcB6L3SLth6l8sSiyDH
         JZO/hezqSJMhKJfdt1SJGdLc0/ApzgHHXxB8uTgXvl3l0e7PWf84y9e+5eVQuFvgy20i
         49aorEEQERAdA1duKLRaV7rwcL45WNobieZTn4D8qmx+XEVIB+1OTnk785qPwmbJ3XLi
         gNtzKWB4CiAel2lXKT9TEezqJoit1s4Y7vggFzxKIfth5+2qpG5xFDFUy4JoJyk8J2yj
         m23w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797529707; x=1798134507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IS8Ewvh/dMpLbSWCO51t5KYqgAUw7ZJNaWL2NH02O8U=;
        b=xphZ5kDdRU6WnTMiTmZGu/+D4bdXJ/wGk7vod3t46aGdE+lERYQdoAV/rvhh0AFii5
         MXb22cUWet5JnrgZXCFcuzpoTGovbc55QfdymP/8AqJe+gsAAIX2sIMuka5773NYKahk
         8D2VXqa8l67aVo021XdOTEYnDWpRwH5ThLkaFgtnj/RzIcQVGTQmOOAMXrSIHZ1nh40L
         LC/bxQv5N4T2dj8CphGjw5wus71/KAec00miyCxOAlp4xf62MpngGkqB1yq1ZxtETIbu
         9xj+ukeqYAWVpVK2Za01pEk50mEpYinAoWKRG2nR/aFD96F5KrxDZxttciQaVTT/JsQV
         txSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529707; x=1798134507;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IS8Ewvh/dMpLbSWCO51t5KYqgAUw7ZJNaWL2NH02O8U=;
        b=YuoFNcP5HF81CQtLwdjbcB7AAtCErRYTpipPQAq583S/g9F4ZEJK8vposp/3hH/Hyt
         y4OW2BrN9Kp75jnTw4nX/jsxi94CKM6gpIqCCSnjadIKqV79QVZtpXaI3ftVaPB+Vwnd
         1ovQyaUC37/njk8gXHYm4W2SttB14tD4nx4OQVqMvY4/qKQS/I8zjUNP0K5gel9IznH7
         gQ7F9nzcWtzoGCekMvJPIjFr4OSmQFW0M/CxbzpkzowzGAR3NHQqDN3jPfLMfxFn3UQv
         D8wjZA/hJnk9rNNmQKCM0Eif/ykWBl9LpB0z1Buw4JmWAKiUKwM6s6HXWFfonyLMJilv
         J51w==
X-Forwarded-Encrypted: i=1; AL+hErHu8FOVX8hvcXROnJTZCl9J8um3hPsACbUAYVz6rDmp7aGLHhnA4fATERBuf5GqlfYCC9dkZg+vRRewzOLp@vger.kernel.org
X-Gm-Message-State: AB4q+uEamNtFooTxEsBowWR6NPFE3fOBOz48mXQ1guwT+hvuH21B/9Nz
	PB2fNtio1cutPLoor3unCfv9F1SO1kFAdnE8c6zI6dCPCugdXiCacQvGQmq2jIe56xte/he+0At
	hs7wnGKRmqY763ibJxmExtfBV3gzVqn4=
X-Gm-Gg: AZFdTZckaaBR2fdcHreUKBNtUPWBIJLqcSyxukSKN+/5znCIPWq2TL5sd9k3YfWKpxE
	yOaMHuwAiVzPGaNEGCyJs6ybO2kV8nCrQF0tEYmkuQXP2vlvagEVkT3D7O5LWxCiG0ad+Hs/iZ4
	wH9e9Vo1/q+4qLevEmj+KeXIMjRjuB3FMsjy1sYoZaLnwZk8K00a71fSjbnDQ9J5oud21toPTmv
	GZ8p2LE3rloA24uAdas8iDiC7s85sUmYc7rPfBtVwQUYovcm9izcdVwMnTS+YcXxohoWCVE4vhT
	EW/YB25vPhyJPWx3IGjRW5e62/vrJM0iyU/NW0dftQAGbhC0hGUv6k6rvG1ekRS2tmNxV3Q6Ucb
	SyISDGTBbiv1sdtyF75U5HaEjgb4pS62btAHFxK/eUH59AGkpvpCZJSH4yA==
X-Received: by 2002:a17:906:7956:b0:c55:4202:ade0 with SMTP id
 a640c23a62f3a-c56a35a1a86mr204295666b.8.1797529707271; Thu, 17 Dec 2026
 09:48:27 -0800 (PST)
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
Date: Thu, 17 Dec 2026 18:47:51 +0100
X-Gm-Features: Aa3M54r5gQFdzpBNGLQxl3rYsRCu1C0rinIUgOkzYVnA5yUNS6m-MWdOgCeSoiY
Message-ID: <CALWcw=FvoUpC_4RbGSeSDTW0-czCnyuitnYv4GwJyjZM-6=x_g@mail.gmail.com>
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

Which mechanism, or API, would you recommend to implement NFSv4 ACL
access from nfsd to a Linux filesystem then?
--=20
Internationalization&localization dev / =E5=A4=A7=E9=98=AA=E5=A4=A7=E5=AD=
=A6
Takeshi Nishimura <takeshi.nishimura.linux@gmail.com>
