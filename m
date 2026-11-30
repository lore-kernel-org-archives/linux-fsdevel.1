Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796067097;
	b=jWYsKTuZequhpO4wT0wMMzg19y/6h/ORvy9oh6J+CNG8bqfbznwWgpbl2IpqfvL5deUF
	 VOB/zzitkBDfGw/1lujxpFKG6gfhGnBCkqgYuBfz00e7dbsSZRSrF+jH2Dgb7/4RoUHBw
	 Gr784KqfD2kGysXX8SIq5nGhb8oaeecNGCvYDdTcp3rkwLms+pjWjdDooqtNNgmMPfOIL
	 X4yJ1UBbbtb3VpA9TFdd3cjU19BNjtYYtuE/Z3mKnA8IxIIFmjQo/h2Jt7hppENj/AKrf
	 SQlGTX9/1khgiAvlksItJN+tIDI4PC2UpzdsBP0XES2drfk4yPhGcW04AcZFQbnBCjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
	b=yQ+UUMGv1OvRgqXKT/Gw/GUKUAqGN2Tv1N5ivOEI0c3w0a8Pjd3co1nQHoEvUD2dDt3v
	 eNcms4MiUL9llTquvmwfWgox4fC+AEM3/jA/KJXDVhDUAUmzxCiGZJs5aRDAIr6BxNhPy
	 gRFFQJOxLwHlK+yjBt2+SrqMoUsyOi9czizXLeTxRNORQziA9BOm3pO6GFGMiZBbCgwQZ
	 QYcKHawTHyPstbTCsiTF7SeU64IFFaCej1cALGS4R05W0lTBNzWmCaAqKwB6gbW2t7fzv
	 tNTttpg4VxBc5bkMXSdqkHRLN3FURsB3bMf6ZZib4qCp6mYWZMQV5GgifZGZVUY+yIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PEuEelGy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74724606A329
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 19:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74724606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PEuEelGy
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso12919278d50.2
        for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 11:31:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796067096; cv=none;
        d=google.com; s=arc-20260327;
        b=rHlpPgWvgYwm8LnVPke+88D4z0+bMngB8CZFgX7pgjRfqKZisI0AuFDtmYmor/ZQ/K
         Q+oIe8+Urj6VCEg8rLpv5uw+4gWiC/RAGruvnnLP7uA3VXvtTKHqIlNmerWpIlhut6zd
         gy+ivQF0OLHrBgY/H+n+h7KYP6kaikgTWMCEV5ADAjUaBp5frgnspBVLV6Pgdr9YOkj8
         NiLcJtDrPZn5QOSQ/3XuQ1qDZzyN1qd3AzmpdoCvw5X8VkFRFnDKdXo4NnQKSq+++Uof
         JZYw7g6aq4F4NoeHSRN2nVlWxQqrmdzQ6xPz6ZLH3cb3ilkDCpaHxyOr3jNxTFVQFHqG
         Mj+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
        fh=tD6GM3oPYvbPVnKgROrL3OsAek97ueiKD7WVkdwfcLQ=;
        b=EFE1c7vpayMg6Q7RH9i3AcKfmYXvnEq9x2QSRLbD7pZuWiqQEUXg4vyUNJWGxFOaPc
         CAEha2MQni3qInterVTBH/DFeO9gVpzfAewQ8mr7RBJujsZX5XFXXq6arUTMNFdVo1Kj
         A7klelZYobo5OcczGk5Z/Dy521ue1Au9GrJUUbmu+Ramlr9BrX/m8pKAB8CzVbBIzVLv
         Xp0qzHnjTNbhO1+/XBV37pyb/MPhnDB5Ved8BicZqFZUXjL1CE85VoQ/+bASKg0CzYDd
         ykEWMOqR4f998IVX674lWlKXAUrkwi2QhzVaJSGmonLvhkXQpax4Id3Ke/TEAD+TDtS4
         LD6A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796067096; x=1796671896; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
        b=PEuEelGyXhdRAar8PDfzmPiPpttUiLyIHdESDupTaUaL5FSCegYgYm2BXuecJnMctm
         19aIV3rP4VzftmgFgClKDsH4WZUzlmNdQgdj4xR8ehwuNNAhdIoEBES162etW3e8+N8f
         X75z/JYcBT6QlRW+LcSjPkKatHc+u8TYj7dqjZ9A/1llGxLN/9jzDbxb2ttnvIpDQxc3
         DyAnJKlxFjB4tk+NtX+j8ayDn+nSSjLA1SDTRfcUA0Pqz8NdjKrvBxKeCtsp4S0YXcKF
         D4q3rkRrj8mLH2ph3PSjS++d0ANH8jzgBRxF5+Tj5uNGlMZUiXOBHxHxRI7yR9MfunPG
         KRMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067096; x=1796671896;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
        b=Q2hvbo1lwJjQohK6B2pMtCKFZqMB+wr0m79FSrRRj0+iJVrS2QpnP+MuEDLuaYSJ7B
         e9/itwXWQgXrcWaZpLyNNlXCpmgwZXmzvBW+GIUawDHmflJNtGJFypxhvcwLc+dON9jj
         ZRufrtVwmfvRd6il8wL76iwZ05Sgr2zsgq8hX7U4+oM4EHs0FmuJ4p1gdfw5+YeZaZO+
         aLwxEsrjqA6tF9/J2osCPQ5Jh02/RY79I/sXWSQgccFRPqK8RbemyegNcSqVddterStz
         y68ceztddboZ2y435GxZVpEOzD8ifvcy8eq6mr6JUH0Oi4dvLqkEmCb4yUEw7Zn2iZLu
         ewgQ==
X-Forwarded-Encrypted: i=1; AL+hErGtE48HqbezNVq+PfAu2oJWSD847l60RRRBuhI5IGjSjCVtfcKfrnxDDzn5FSQnZ8m5S9UTh27SFk3R6o9f@vger.kernel.org
X-Gm-Message-State: APuU4Z9tMZwNT7U85YdNV0PNc6jEofY9MrfeXMNci1O7PwB96A4ptD5S
	92YGtEGHcihqPSOLfIK4sckbst0XLapvw5T4yPpCCtAgXIJGjUDn1c4z4YCCR/NYmTJndtARfay
	7GQufPGZD016bbiDtd9El269hpwDOgXbb3Lr3mNfZ
X-Gm-Gg: AZFdTZfH5D/dwQhbexnZm/N4WBs6WV/Yud6+w7JI2RIrQ5OjBgULSCwXIXMlqQM06em
	gsDjtjAHb6VW0p8+kYnRaZpG4kScARW0LjDDiBgIO7t9AVCn8ez+Ch2tlgYhhKVRYlAj+roSB9m
	PievhCoPTmPsxvMFJ2fIaUC8ZYcQbi+5IqtgfsGWo/PWtKdIwokCGXPFAkOzonQ/AcnAkfkQnCs
	9P+9yFMPwcmf5HoRJPB9zErkWizJ6cvakJD/5ouRIOYvsNQrWQ/OC+LpDo4sPHrtVIjTr3Y3iBh
	/g886D+D6vsBV4fORR5SpqcrvhDaT0SW1P0SUxnOaUQMOQ/46C5OwLSJ7bhWNxowHsjXN0hg2Rb
	ImN1fGWmx18iAstJBTqQCy59PVNuu/QmQMLTZ
X-Received: by 2002:a05:690e:1444:b0:67d:b8a9:2575 with SMTP id
 956f58d0204a3-67df43f279cmr12117246d50.30.1796067096469; Mon, 30 Nov 2026
 11:31:36 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Andy Lutomirski <luto@amacapital.net>
Date: Mon, 30 Nov 2026 11:31:23 -0800
X-Gm-Features: Aa3M54rj6RGojO49SgiXSP_2-zkb2g5ubFsZHJUbtaW9Pa2HF2zEsbJU30zucG0
Message-ID: <CALCETrVHsA8uW3sPiR2x6oucq-be9eqB_QZSvK3=s8qUF2MiLg@mail.gmail.com>
Subject: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Christian Brauner <brauner@kernel.org>, selinux@vger.kernel.org, apparmor@lists.ubuntu.com
Cc: Andy Lutomirski <luto@kernel.org>, "Hallgrimur H. Gunnarsson" <halg@google.com>, Serge Hallyn <sergeh@kernel.org>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>, Kees Cook <kees@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>, 
	Linux FS Devel <linux-fsdevel@vger.kernel.org>, 
	LSM List <linux-security-module@vger.kernel.org>, 
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev, 
	keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, 
	"open list:KERNEL SELFTEST FRAMEWORK" <linux-kselftest@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 5:39=E2=80=AFAM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> But I really really want to merge CLONE_NO_NNP. But please call it
> CLONE_CLEAR_NNP from the other thread. I merged CLONE_NNP for v7.1 and
> it sets no_new_privs on the child, so CLONE_NO_NNP right next to it is
> going to be confusing.

I agree on the name.

I looked at the code.  I think that the core functionality would be
quite straightforward (like ten minutes total writing the patch and
some more to test it a bit).  But there are two messes:

- apparmor has this thing:

commit 9fcf78cca198600b27c44b4e50f00f8af3927f17
Author: John Johansen <john.johansen@canonical.com>
Date:   Sun Oct 8 18:26:19 2017 -0700

    apparmor: update domain transitions that are subsets of confinement at =
nnp

    Domain transition so far have been largely blocked by no new privs,
    unless the transition has been provably a subset of the previous
    confinement. There was a couple problems with the previous
    implementations,

I'm concerned that the whole mechanism is unsound with CLONE_CLEAR_NNP:

1. ctx->nnp is a single label, but in a CLONE_CLEAR_NNP world it's
possible for a task to set nnp more than once and to have labels that
are not logically subsets of each other at the times of both
enablements.

2. As noted by the comments in the code, it fails to actually capture
the enablement of nnp -- it captures the first exec after enabling
nnp.  But one could set nnp, then set a malicious seccomp policy, then
CLONE_CLEAR_NNP, and then exec and change labels, thus compromising
the new label (but only scoped to a new userns).

I'm honestly not convinced that #1 is an actual problem.  #2 is,
although it's arguably a fixable bug in the code.

One solution to both would be to disallow CLONE_CLEAR_NNP by an
apparmor-confined task.  Maybe this is a good enough solution to make
CLONE_CLEAR_NNP useful.


selinux: The logic seems to all be in check_nnp_nosuid and its call
sites in selinux_bprm_creds_for_exec.  This has a similar issue to
apparmor's but without the exec complication.  A malicious confined
task can set nnp, set a malicious seccomp policy, unshare and clear
nnp, and then compromise a label where the policy did not intend to
grant permission to transition to that label under nnp conditions.


The problem is that my proposed apparmor solution doesn't apply
cleanly to selinux, as there is no kernel-level concept of an
"unconfined" domain as far as I know.  There is a "permissive" domain,
but I don't think existing policies use it for the unconfined domain.


Anyway, here's a concrete proposal:

We add a new LSM hook clear_nnp.  The logic that one may only use it
when unsharing userns goes outside LSM (because there is nothing in
the hook that indicates that userns is being unshared, so it can't go
in commoncap).  Apparmor implements it by only allowing unconfined
tasks to do it (and apparmor devs are welcome to change this policy if
it becomes useful).  selinux adds an actual new policy
PROCESS2__CLEAR_NNP.

Open question for selinux experts: does this need a policycap at all
or is the handle_unknown mechanism adequate? Should the existing
selinux_policycap_nnp_nosuid_transition be checked?

--Andy
