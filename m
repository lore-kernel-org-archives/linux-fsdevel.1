Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797595788;
	b=kY23E8BA1fVGdXOg4h5w9NnGtykNB71PgLQpWGHicuPulaK+OvcbNxvWOul3GYqkDF6r
	 LlstRWf96c81t3sobGPgtK0CBnR+PVsIPtRCjunjV560D2MOf3VwJDcsA+GOnC+U9oDST
	 78OyS4/xvQ9ZWq9IAk8Zy+vy48LhozVJf0hbWaoi23DBO8F+jz6Ck8NS25WNX+RBo0BZi
	 vVzAutzW/kiFQ27WB7PmpWuNFst6IZQhMfxIDy91X9GV/SdQmDUnThjD6SBNuaOUR9L6H
	 u895cukpfcsvWP9i5jyUg84vRP3WPCZd88vpO78lFCItKcOPFtfFxvpINARFSmXKqNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=TRg0P0VIKkU16q73snmO6CIdLhG2sbE21+hTA5NfIjc=;
	b=ZlExPxhHgV2f1OrIcJuObN1jDIc7qWSyNHw/ufhvjYOthftJYJdQz4ICsGWkPF7BXNqa
	 BZzb19LK2uPoATyeHZtzSGBI7r6QqpJcFtt36hSpAqp6EJHWzYdLRmfhTE4RgSGVjLKbk
	 cJeffxFMneyfe5UIw3o/bTpIhWi2LyUKMi3PwTuOfEwXJTRpuNUo/Ka1sc/njtH0Y3d48
	 I1DtS9RAkEFwQK7SHv2GFWjqOvVlLXVw+PrrL0GhIz0NSBtuHn7O2U+CLM4FxeOR6/sN0
	 h7q9QWTBhNyBPFQYMxYxK6bCVr3ZwY2bk0LyF7pMcpxKKurJyLcYIWBtR6/16WMlt2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QrAP16T8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6428606A331
	for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 12:09:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6428606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QrAP16T8
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-97ca72f2cd9so974316241.2
        for <linux-fsdevel@vger.kernel.org>; Fri, 18 Dec 2026 04:09:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797595787; cv=none;
        d=google.com; s=arc-20260327;
        b=alctaghTO7Y/OaoGm+RoV8YcVIMOUeJncVk89MI1SjyL/suMPG27ak51mnS/vQjq9L
         eKr2mRrDkKw/WsfzxYzhUIxkc0dtcLKYV9Rf4m8kehkn7B/dlUMFZHsrfKhsb/GquPID
         tBxgeQJjoE1VxZQA1NRTxqXWJPDhe3L0uxL0GEvSfHl8Wg73n0Yg0ZErXkEHP7vbkPrs
         RxVx+3Go3/kBD057q4jyt+xM1MxFx9wGAi1B1UnKlXP6iBZyWfCYFq5pWh1qtPqKpX39
         gxQOC77OhGlcLp9eVLDQ2ZmAorNyklOBtIq7UcpixwVB75LYo66E0EhjufPK5wjtLfgd
         KDFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=TRg0P0VIKkU16q73snmO6CIdLhG2sbE21+hTA5NfIjc=;
        fh=Z89gteTBnlu7dbBI/ZUhgehfDUORDoIgzsi6mcZdg8s=;
        b=NFMFl3G4y2Fl4+WygGrdA7tksHQfQPnADV7VHWhMrvL8HrbhA7DtJkVlaptw+1IKIp
         FDd4kT494HS9yASUCEn3Di1JV/tDxpbxcP61LlLWMp0Inz6ta42+UeAjjpv6KX+zsi1U
         lv3yZI1LAajLVGehUkSIP+t6L+AsNYQD2yoTsEYDcwoVND4FuHW7CphH54NZPUPBMQX8
         upGVxyAFgdhvjfXEuxjBAAaAC+ErdvX+mt9LNpC54E4oAKCsA95FLBhNXDrDao8lWBDZ
         7C7OGDBLJPwmZB8d8vKdp9lDeDBH4hR02/zlAU69NanVsL81HgF5lAYd5LchycqaVb35
         7zyA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797595787; x=1798200587; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TRg0P0VIKkU16q73snmO6CIdLhG2sbE21+hTA5NfIjc=;
        b=QrAP16T8E1gohzfuZI2u570CK59FyTqbQdHpgyF4HO5LteSmtuM3MkiGXBcj5Nyemx
         UaQ/YUsJ8i3XWDDVFK+4Ri3afdXF/TX6ZmcUveobylcZz87AAMIK5th6ScwYkORZ+XKf
         Cd77FeHZPIzXo0HaIhP8A/0Klk1X9ouOhSiN17JjRslVPggXNyIKFfXme4/lHXpZSo4H
         3Sb/Gywi+BOd9bFaqvX8Je7b5vUz6lgvDn/QxLlLxS5b7FzOqC2hQhLejZQIevEobQA+
         DdbBNRQmBavw44bWtAVzXHPdu1v1o10lL9m6pdIIAAZHNpIduEcqqy8M7rkwYutz/lyf
         8Dfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595787; x=1798200587;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TRg0P0VIKkU16q73snmO6CIdLhG2sbE21+hTA5NfIjc=;
        b=TIvp0zUWzYhiBVx4vfjxetNynmfdHpXImi7qvoWiukjBoxV9be3IhZEnQOfmfnoS34
         06JKo/lZgyV5RrSPCUKTpqu105cVxRKku7aaF73f99hLyBH/TK57+vrl/dnjLHa27yx2
         TitwIuOiiGacvl7HowcSHNOdg1BUWTg5YsFd0ga7m1cwNWr1Kh1mdAFsW+Jk1SWXd+p4
         79n0zY7Pn3V5Ll18YqbNo6b2ZeWSAZJBh5nyVCVFHN68neA3iMyCQ//h4O5TXsn5KBMI
         lwSu1K0aqSYVgtFeiKWxAUQfMh3y7f5rY1uhWc/zNl2Sw11CCbQEf6Q64r405deTALEO
         idVA==
X-Forwarded-Encrypted: i=1; AL+hErHQsW2q7KEp9QNHySIoE19BrI/UP7skeADlksmkkX0SB2ooRVmZv3oQwUi80713+QSCyZZxD6vlTsLUslM4@vger.kernel.org
X-Gm-Message-State: AB4q+uHNsJSorj+iBE8C65mC+ly3C9WjwERhN9dc3xvG9KhniAOemhCW
	/2+58qPHosFKvgruCEJbcirtflUKGXoL33bxSCFLsJcRDyPka7e5ImB0yMEPxI/jUbDlvZGqygy
	O8hvDTerBVGLo56oX8V+rHTNmOrivUzc=
X-Gm-Gg: AZFdTZfIQzo4vljlJj80E+5Iks58fOuT44PWEr5IN1A9yGiqn9h3tELmI2Y8mRmq4TD
	yNuxi4Nhic5iV/OOJnJpyO2oTE0v5g6KeBKq/BBd+m+L5WwG4bnvrP10VPAhb4WUZVMxGMabvBY
	z/wnCMnwa0ZmJkUCJPQ24va6LniBCU5w2y4Ilj05UNA9bjs/OztmKAUg5C8mcqbaVQZmK6gA+ru
	T5nar5zOSH9d7P80LG+m9zbph397dGwdeYhITU8OH8YsZDoUnXD1Cv+negS9/GH5XlqF9yyZL7f
	GJVHclQrQSZeRY+Tjm+IEGW5WDAt0zNTF7mGOVqSSsCO5wtX6L2hHSSFTPPyFNOBYAwdfOIjEww
	A3yWcDF3OAP2D5FfmDZKvLAsNpp5rKtdq+iw7zpJfxZgZQ1AAZNIu7ojUm7LcYSbiovSVrk0/3B
	/VxwmGZhTa2Us0pt5fwBLJ6LD38gsBGeLeK1Dm
X-Received: by 2002:a05:6102:5813:b0:7cc:1b19:9258 with SMTP id
 ada2fe7eead31-7dd7ce520e0mr729477137.3.1797595786579; Fri, 18 Dec 2026
 04:09:46 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Daniel <florindanielflorin2020@gmail.com>
Date: Fri, 18 Dec 2026 14:09:35 +0200
X-Gm-Features: Aa3M54rB9-aQxHDPEZL7bMdJLOx7VW5KCRdst1x3omEmnBj5aSFt_e0_h8YGJWc
Message-ID: <CAO=70tRTYb+MT-0Z_67isNB_pcH4kxuFTanaytiAKO=mnej9Zg@mail.gmail.com>
Subject: [PATCH] docs: proc: Explain how overcommit_kbytes affects CommitLimit
To: "corbet@lwn.net" <corbet@lwn.net>
Cc: skhan@linuxfoundation.org, rdunlap@infradead.org, 
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The /proc/meminfo guide gives administrators only the ratio formula
for CommitLimit. Setting vm.overcommit_kbytes clears vm.overcommit_ratio,
so that formula yields just the size of swap.

Document how vm_commit_limit() adds the fixed allowance to total swap
and compare both settings on the same system.

I reviewed this change. I found the issue, drafted the
patch and commit message, and checked the example.
Fixes: 49f0ce5f9232 ("mm: add overcommit_kbytes sysctl variable")
---
The arithmetic was checked against mm/util.c and fs/proc/meminfo.c
for 4, 16 and 64 KiB pages. No documentation build, runtime test or
checkpatch.pl run was performed.

 Documentation/filesystems/proc.rst | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

--- a/Documentation/filesystems/proc.rst
+++ b/Documentation/filesystems/proc.rst
@@ -1219,23 +1219,27 @@ WritebackTmp
               Always zero. Previously memory used by FUSE for temporary
               writeback buffers.
 CommitLimit
-              Based on the overcommit ratio ('vm.overcommit_ratio'),
-              this is the total amount of  memory currently available to
-              be allocated on the system. This limit is only adhered to
-              if strict overcommit accounting is enabled (mode 2 in
-              'vm.overcommit_memory').
+              The system-wide limit on committed address space. The kernel
+              enforces this limit only in strict overcommit mode
+              (``vm.overcommit_memory`` set to 2).

-              The CommitLimit is calculated with the following formula::
+              When ``vm.overcommit_kbytes`` is zero, the kernel uses
+              ``vm.overcommit_ratio`` to calculate the limit in pages::

                 CommitLimit = ([total RAM pages] - [total huge TLB pages]) *
                                overcommit_ratio / 100 + [total swap pages]

-              For example, on a system with 1G of physical RAM and 7G
-              of swap with a `vm.overcommit_ratio` of 30 it would
-              yield a CommitLimit of 7.3G.
+              A nonzero ``vm.overcommit_kbytes`` replaces the percentage of
+              RAM with a fixed amount in KiB. The kernel rounds this amount
+              down to whole pages before adding the total swap space.
+
+              For example, take a system with 8 GiB of RAM (including 2 GiB
+              allocated to HugeTLB) and 1 GiB of swap. With
+              ``vm.overcommit_ratio`` set to 50, the limit is 4 GiB.
+              Setting ``vm.overcommit_kbytes`` to 2097152 (2 GiB) changes
+              the limit to 3 GiB.

-              For more details, see the memory overcommit documentation
-              in mm/overcommit-accounting.
+              See Documentation/mm/overcommit-accounting.rst.
 Committed_AS
               The amount of memory presently allocated on the system.
               The committed memory is a sum of all of the memory which

base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
