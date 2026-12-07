Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796657474;
	b=L4c6UYVmSZpYcArB/xAngjCYY2EhdO+y4rmu3g0XjfDwIpWD20rNQQJgez6FzaRaZTPU
	 2Qm4lFdaRBNStbFxwcl3YXtsJHL3Iih6qh272Uu4JE50XVNnKffsaQWG2xWEjAJ2+uv1J
	 2OVE/80bKuFVqA2Tz1JmTz4MyJCm7HpKoInTdJeFAvRz6ggTKD8qmVAM1yz9DPyaH5NFy
	 5rxHq+Ei3SeRA2bYlKOvq0WZuChyrgvDJqhtdKLgK525JfYM37eNq+aHrD8oUxUWKoVRW
	 YikdyHnyLBcU7bKB43CWhBgVCMJRNKCsneRVyp2FGHg7CfOSa67J1nmkLyJj8unh+QQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=utvhWFrGeLyjPiEyV3gyWGhTOY/1yTTsyb0XULDx/sY=;
	b=wpUQE13V9jAZtzIn3kk6oeDD/Mnoeox+MLFyPULGp/U5QMuHWWEAL4LVLANMF11EhQty
	 IEKM39nCx34LZTjhJ/wWVH86s1DwmhEkf6CufY14TywC0LhMkN0Yi2c49CCSjU2nANz9u
	 1R0zpfDovv2AvgfqymqAL55wOkmaGsZfj7o+KYVFWnfBgN3MUq0L0Nau2/JGwNcxA5H19
	 FkFX3Dbb3nhD+6GhfjuiOXmE7FgEgc3XdMfBcIn4LDmtUCJ0WRCst7Ebb432sGsv6vblS
	 yXsqlhiAExGXp8Ah3tH4KbXFGAILIKMOzho6PnLgtIiLgohHyvDdYAhOuJa605cqHWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gu3UOK0q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 477E1606A68E
	for <linux-fsdevel@vger.kernel.org>; Mon,  7 Dec 2026 15:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 477E1606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gu3UOK0q
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so4482563a12.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 07 Dec 2026 07:31:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796657473; cv=none;
        d=google.com; s=arc-20260327;
        b=jc4uCXDPZ6AyqRfMFRliTYhXylW3eQgVyDWwB6Fr/nlH2wbxtY+pT7R9keurzliAie
         9cze3ujZzF0xNOx0iLdd+NhdBQ9jRecwTgtoZsq8klCa8iyORky0XPIIUwLva0yZndAk
         txDFhLrQuogW4jec0OsZvNcMjFi2MXVdjWbxCSn7rs+E9q3g95avxRFMTtjgeAMjh2v+
         byAhocNoRDPFUH8S2pqkUL21kmqv1EGIIttsAn/kEfgVxlg5w+5iYXpjQsiiQ89SZqfC
         INFigUhtM1NAF1sSp0aTevrI5RPTac3hxa6X9bYBtX/mRGoKPmufMGwSwKUu/XOvmLNU
         Uuxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=utvhWFrGeLyjPiEyV3gyWGhTOY/1yTTsyb0XULDx/sY=;
        fh=HylA1ViUf6hKTOxkVAiwB84sZ+p5is8HiwJRtXCYQDk=;
        b=OxOJZ9MhPsaWjALHG6GMpG/BoSoxqgdcV+RKB0+eKKVDt99c6NHLBjg4oln/eFE6ua
         Ulr3Ix0/Jv+tc1HHzXLnpA2Y5VFf0B+BftgzXvDm099DFIiX04EgR2UKMLTORhRyn9UA
         Fqb0mi60FMVOzPiwBaOtZwwHHScmCQXaSX7Cj/bKPuk0uS5cAW9iroER/ZA7huRQGEP8
         BzELj7k+w6pabrf/IebWVmw/NepB9pqXEeJ50lvxQi79MrvoZoHVQZQNfcjiF/ZJ7tJ3
         4YOOxpd0VfQP6SGFgV3dAaYjEPfwGPmiQ0Y4HmpjlNDQjidNCNErv2DXKIAqOj3b+INk
         z32w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796657473; x=1797262273; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=utvhWFrGeLyjPiEyV3gyWGhTOY/1yTTsyb0XULDx/sY=;
        b=Gu3UOK0q3xookYu2uT180H8T8TnBJ6cunxOB2Yg7zPgmS1H3V4+RIk9H/oRpmKWpXt
         ox2q2hxMWrG2uHOrLNq53Mm6ouZap1JecQOH5ZVd9xkoqJcL38ybkSrhZkO1olB9+t41
         miTG6bb032EHxB8/FmF9pwi5J3k4DVlX44lwLzH1QKu67vOd68vyqbLOKmb16UROgQiZ
         xSpVpyqeZ9+bhrzkn0PD9DWTSs/bcFDVL1TPpXIoUQFqIcP9z14EeeS5VWj0DiNjVpDP
         hnNbuwf2YHGQxwO7c+Dc21VWiqerDS0qzyVQNna/ptJsyRLgsYA+rAfEa/+XtpiStr+f
         rRvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657473; x=1797262273;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=utvhWFrGeLyjPiEyV3gyWGhTOY/1yTTsyb0XULDx/sY=;
        b=HHFgL5niJLAaDCdKgghKKCeNcm+chScE+ebpLmRNmNnbaxdZweKIOTOMV7i1SIksgG
         7IFMHHpGIdINUTZsh/18wsOgy9vEbNCiGFYj84J9UQYBTw0666RCp45nyZHKMLxsMjGz
         G/I2LgPFjX5kWt3k/kmrAPXEDUbr5/7sttiwHuQpiOuMt/chOdhHuhaWGuei2cFsjiAG
         e1qcztAyjI1YKZJi+q8bc1KrD2PVoNQJB9Y/c38Vzuq/DgwMESBtWv7RBaQyVtJyuxrV
         gvt2KVtbdvurK+l3/j8aoEbWTle3+Yd5JB999dj55ah2SYtRX9BVxafp0ISQJwbc5rSd
         Sezg==
X-Forwarded-Encrypted: i=1; AL+hErET5R3M5QHakxkz6YEN/qn4wzmNKABQz2pYlhEQWQGVLufta3z3uC2DIz+KGtKvuppsjfrFcpXoB3znoIIj@vger.kernel.org
X-Gm-Message-State: AB4q+uHGpPzNvGJuEdf5czIrvwLQdDgOCgi3eIuvXFp+KPyHJjO4hwXZ
	Qa+2P0A24/8ELtlZLWOsGw8W+y25iN12z3GeRRG9jXoM8w6ev1KavHbKJJr+/0tmC5dQIDNbvoa
	8czqz8H96r9JOj570dvWqrTIXemqIkkM=
X-Gm-Gg: AZFdTZdvaUqzamVvfwXBnmPUAV3GwiDJf9hn6JoDfW68bmuIXVJZ3wXREwFNFARMXPo
	iX1ecBAJcfBpeahuVaruZtp4qJKUdu+7A9RkO1qwSk1PPby8LJwjZOMOo/w/9fYzLdem8aky2Ft
	qnU9YDF42pYVwB94WPS/dU1vRzBb6MKCh1BRGmxuew/JEYAoXNpVWoab4aub8Gd9WSo8cvHwV+X
	9pN1JnsMnKBR7pcxcbQF4whC0PDta0cQXdl8wsgyYSYBB6VX5GK6UhT75BeR73ztc1rsHipGW0P
	7CYA3j5Jue4EHCvYqIJ19c2IUP49r1bLqH1eIzNznkIEqG0WHf1ddvt2JjJEoU4gkqImj1tI+Rc
	ump6t/VUvY0FZNonExZqaXHxXc0HpVvddUIgal3H8ZdXspLtt0e1VbGiv1EJUCM3WxO85c76GP2
	FmmWh+tvYQBnkKvJyYdEQmkuB6iHeGXq20pFDonF76hHFBg3b4aA==
X-Received: by 2002:a05:6402:2713:b0:6b8:7e86:3e90 with SMTP id
 4fb4d7f45d1cf-6bcc2254933mr6524952a12.38.1796657472425; Mon, 07 Dec 2026
 07:31:12 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-work-landlock-tsync-v2-0-c81abb696388@kernel.org>
In-Reply-To: <20261207-work-landlock-tsync-v2-0-c81abb696388@kernel.org>
From: =?UTF-8?B?7J207ISx7ZiE?= <ihopenre@gmail.com>
Date: Mon, 7 Dec 2026 22:31:00 +0700
X-Gm-Features: Aa3M54rZe2OWJsGpute8yxiYytYpZgr6cnnAbDg1OEfj-8PjPZFHYP1VSFUuFAA
Message-ID: <CANTrAmxg9CGpJMB3pmEPvYvtUSF6kqkSQGdFxbzsLbhTGFSU9A@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] landlock: serialize TSYNC without exec_update_lock
To: brauner@kernel.org
Cc: linux-security-module@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	torvalds@linux-foundation.org, stable@vger.kernel.org, mic@digikod.net, 
	gnoack@google.com, oleg@redhat.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Christian,

I applied v2 on top of mainline 20eef29b7c84 (tsync.c and tsync_test.c
are identical to your base there) and ran my original reproducer again
(x86_64, KASAN, 2 CPUs under QEMU/KVM). A uid 1000 process calls
landlock_restrict_self(TSYNC) while a sibling sits on the parent side of
vfork(), and root reads its /proc files during the wait.

Unpatched, /proc/<pid>/stat, io and syscall block in
down_read_killable() until the vfork child exits. With v2 they return
right away while TSYNC is still waiting, landlock_restrict_self()
returns 0 once the vfork child exits, and there are no KASAN or WARN
splats:

[poc] while TSYNC waits:
[poc] read /proc/143/stat: returned (exit 0)
[poc] read /proc/143/io: returned (exit 0)
[poc] read /proc/143/syscall: returned (exit 0)
[poc] read /proc/143/status: returned (exit 0)
[poc] read /proc/143/cmdline: returned (exit 0)
[poc] landlock_restrict_self returned 0 (ok)

tsync_test passes 13/13 including the new sibling_in_vfork, and the
Landlock KUnit suites pass as well.

Tested-by: Lee Seong Hyeon <ihopenre@gmail.com>

Thanks,
Lee Seong Hyeon
