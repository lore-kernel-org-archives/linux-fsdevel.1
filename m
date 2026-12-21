Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797888262;
	b=WM6OMLg2II5L8ynxRINJY58VRFloGr4H6t8ZH3yX4ATLpFqQNNQ1cMk3TOVPBmI5ILRG
	 MVIfaCgfp3YiIaf2nHb3rGorQOXn7dAPWZ1sB+VxlkFRlZnnXEv3sGqFfoFQgoiUDRHsW
	 ms4+A3csrpd//IE8OsZU9VxnqY6ZDpB5VRZUFyCQQ4jMDWDtbPeuzT4rgTMRaSYpA5O7d
	 JmT/Huq0/PEYSo8YF2ocOxgp7OLusSayZn66xCBXjqs1X+OQbVztxNTPjGyTivkWoj4NQ
	 tlNFeQmGKeA8nzfLqnVqJGQv2JAx7UWOB4EnNVThiDkHOSm5ZkW0Tbz+3B69s6oTVLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=AYb2JOYgLqhBJf/jScfrcBDP92wKk4wCErTKx+8ElZ0=;
	b=zrUkgFkcP6YPQDRhb6x1k7PCdAHt28aHRCFnI9cTFyhsMVJwTr0ykg1GfNZ5ESUMahHk
	 3Pg8hCWh3NlALUJl4n39qbc+C4FDux0l1wEGxSgvsg1mJtlUpWM8JubltMvj8y3wCk/qI
	 SAp9mGmUeMPWXGEvPsrgtwn7qYkDduqLqA4seAC0xjQ88afgyOLPrnRwm07kf5n43jajE
	 6l1i3hGIBEs2zXh+xjNEmj+8IhGJgmJdL7A3a3bu6xWROtZZNbwZRM2AthRMRjJM2J8vX
	 8jU9/ADjJbm9hkEP7Ld02k6krYXJFtvom0wwTC1YKV9y8d/ckn9r+H37kcCrLCrvUsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBg+9E80;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E2E606A31A
	for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 21:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92E2E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBg+9E80
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-680956596cbso218984d50.0
        for <linux-fsdevel@vger.kernel.org>; Mon, 21 Dec 2026 13:24:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797888260; cv=none;
        d=google.com; s=arc-20260327;
        b=Ci6VSV3fatoMu941nsM6OULIXwZiufS0KaRTeO0H2BzjAdRAd8p4Z8i8n/F9dS8McR
         eWqV8psO8qeLs+kf/7KhZpYn2q64jqp+188iM/LgGurMfdEnvRiUP5h9q9L6+/beJenI
         9RB3j6Usll+SK3M93vPBpYiWNcXYDqkzJqNr+V4e9ux3Kig9ISIjppWHva9pEg/L7sNs
         vb01lIVIBCLqrV31CVCVW5wB+0BMUB0UV5eILTIa/k2co/M9c/kWeqhDOyhyg5CLRaNz
         FW0LMzrNleqtDe3GwA/iS7N6i2rX4o8/G+axkYCnKHHL7s93uK1Lu1pZeZCQV/bDhCqw
         OnHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=AYb2JOYgLqhBJf/jScfrcBDP92wKk4wCErTKx+8ElZ0=;
        fh=B2tNkZXbHwnHF1bq5uU2BWOvpxlyQWc5ypUgcV0xM+Q=;
        b=rLmtVgLn+IEfo7DuycH8BAt4M5DR26fMenI93pjKvsDypLX7xDOj51Rn7qC2BvbYLj
         hDIlRdwgzmHDLXNWP3C4dSBdKqRiDZYWbqa9bBVhL2adR9586NxKKDwprZwwA/Sbpf4A
         JdV4rdPUQ3kSI4r2sZ36tvRLWMre/4hMDP2dbwWAmmXiBVJHRtt5M4rSwmNBCKQYCN7H
         23DgkVdIDXtYRQdOblUCXmY6fcBJmmcgWORFskC4iHo+BvraoWndk55woPPa6mBHrrlG
         Z49Tg7T3kPuNNak7H1XM8hGxf7KofEkBat/Bjo7Almg/4dJPFKbf8qgCKxlbQztknCSj
         GD5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797888260; x=1798493060; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AYb2JOYgLqhBJf/jScfrcBDP92wKk4wCErTKx+8ElZ0=;
        b=sBg+9E80Rn9AdFjVt3nMEO5UffaOqHOPY40uJWDYBUDFjQ48VjFgF1J0veC5j2vLqw
         afzDSoOuiP6nTF+YEfCAj48R3FSjWC86rB+XY50u8Fp4rkipx2fwM7jr5NAWVocU87jT
         yBF2b4EP55uujxHnAhw53wAoVXsalceq3Pp2lvNt3eWwKFugDA7dZIzDi3xNAYFmeLTt
         RtY1epOGEjMy38lXnmyRq41Di5TrtcOmC+HtAHvO3NW7aL8rJwt625XfvqttIV9FIgT9
         9MIbkH11C9J5JjZHPA+JTT3+FCpDRfyWgqwdsm2RUt0vi4lB0PKcKujLf/9nImNKnLmu
         I2Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797888260; x=1798493060;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AYb2JOYgLqhBJf/jScfrcBDP92wKk4wCErTKx+8ElZ0=;
        b=tNf29V4rKLBjQhwNBU3lMOSCRdAn4HIfAiygulc/i7M+1QM+/9DV8ppvN627nv40TP
         EmnyA5VH1Evm/ON8P2+fQb+jo1yl+AlmdPxGvsrUYki6Y+LTrs4B0KgT91to6i4fTodH
         9xcJ1Fl2iLxe746zrGvC/O/ICegkeRO8I26fik4yRFOmH1C9wEJrKG9NCsJya5fL+De/
         0f+RruQbwPdOtfQ2J4ATVokbu1L7phBNlIBabRlZpLvnNLkSazh9DlzwPyTpMNNenwew
         vJSDif8aUuZUL5ueHsDeqrVjUps5G+8CWZAfC3mibJG9yQAPMQycJ2k5ijsiuspdKWAW
         ZWvA==
X-Forwarded-Encrypted: i=1; AL+hErFXYw/RbtPQY3pvc3U5W7X/ZkOvAxWSnorx5jaqeR6uFnXRN5RPdwwXtjev79kYDVY+6u7bGRW91yQYjhDg@vger.kernel.org
X-Gm-Message-State: AB4q+uHPeq/seupjSgLenbA2fRmLAx5ogBj5bsH6/gs4O8I60Scsvy01
	HeM9W9qvDaQuhI3L4uxMZVqJc5AbExFkhrk6j4f/bpS5srSESD8Cwak5/wb3675ZPtxThVVSznd
	95KWw4fV++nfUJHC2foc/lKminp0UPqgyCgZf5kg=
X-Gm-Gg: AZFdTZdXM7utt7gOkiasfRAfGQBRe/NFOabACT11yKZRg6FpxBfbvwY5vqO1nUZfnMQ
	rfV7ejz0sD7EkbHObyfUXVDcK+Mungj4zwAtAPlfSQ/5hZMnuQEYgy9HcvxesKMmt8LiUS1LmsE
	RJNETHNzR5eQS3exXdaJRNIKsJ7eTWVwgNojBGmHDGG1mgy/GQtfAMzqKas6C3SfsK+0Kmsh5jf
	neRQ7WqvYh+ugXTOQITGLqwacB1ypln5Qy+ucbFt7RX8LPJmuADszg2OKa/Y7WQNknxaO49fSAg
	mlAFFFstPvmisdAUfzBShhr1PZBaSjE9jCls/HX/PJ2iGwvKNJoRXOOtegnMkps5awqU/E3MYk7
	TSX5W8LMofL7+q+2vdEBryoAirtCblcNFg46h1XpJJLdbs/vc2UPQru/1
X-Received: by 2002:a05:690e:11ca:b0:67d:b54b:3cb8 with SMTP id
 956f58d0204a3-6820eb20eedmr4397d50.34.1797888260604; Mon, 21 Dec 2026
 13:24:20 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: dave mad maxXx <davemadmaxxx@gmail.com>
Date: Mon, 21 Dec 2026 18:25:29 -0300
X-Gm-Features: Aa3M54pbdc_kuLJ2ZxW-ZEFSDUr1k94i4jcaKB1U3OTS3cxDWF1k1_do4JLS7Gc
Message-ID: <CADy8qZg=2XHb9=wU2gG7e7hjUpP62uROJmy_8R58tMqZkdh9Yw@mail.gmail.com>
Subject: [PATCH] hfs: propagate errors from B-tree parent updates
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, Yangtao Li <frank.li@vivo.com>, 
	linux-fsdevel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

hfs_brec_insert() and hfs_brec_remove() ignore the return value of
hfs_brec_update_parent(), reporting success even if updating an index
key fails. hfs_brec_update_parent() also ignores failures from
__hfs_brec_find() and leaks the parent reference when no predecessor
record is found.

Propagate the update errors and drop the pending split node reference
on insertion failure. When searching the parent, accept -ENOENT only
if a valid predecessor record exists, and release the acquired parent
on either error path.

Keep fd->bnode on the node whose reference is held when ascending the
tree or returning from a failed split. Also propagate a failure from
the recursive index insertion after dropping its temporary references.

Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
This follow-up applies on top of the reviewed HFS v2.

Validation: checkpatch reported 0 errors and 0 warnings. All HFS
objects compiled and linked into hfs.o using a prepared 7.4-rc4
build tree and the matching HFS header. Full module validation was
blocked by the missing Module.symvers. Runtime xfstests, KASAN and
lockdep were not run for this follow-up.

 fs/hfs/brec.c | 30 +++++++++++++++++++++++-------
 1 file changed, 23 insertions(+), 7 deletions(-)

diff --git a/fs/hfs/brec.c b/fs/hfs/brec.c
index 8ef270f..95e4108 100644
--- a/fs/hfs/brec.c
+++ b/fs/hfs/brec.c
@@ -146,7 +146,11 @@ skip:
                        hfs_bnode_put(new_node);
                        return res;
                }
-               hfs_brec_update_parent(fd);
+               res = hfs_brec_update_parent(fd);
+               if (res) {
+                       hfs_bnode_put(new_node);
+                       return res;
+               }
        }

        if (new_node) {
@@ -268,7 +272,7 @@ skip:

        hfs_bnode_dump(node);
        if (!fd->record)
-               hfs_brec_update_parent(fd);
+               return hfs_brec_update_parent(fd);
        return 0;
 }

@@ -419,9 +423,15 @@ again:
        parent = hfs_bnode_find(tree, node->parent);
        if (IS_ERR(parent))
                return PTR_ERR(parent);
-       __hfs_brec_find(parent, fd);
-       if (fd->record < 0)
+       res = __hfs_brec_find(parent, fd);
+       if (res && res != -ENOENT) {
+               hfs_bnode_put(parent);
+               return res;
+       }
+       if (fd->record < 0) {
+               hfs_bnode_put(parent);
                return -ENOENT;
+       }
        hfs_bnode_dump(parent);
        rec = fd->record;

@@ -446,8 +456,11 @@ again:
                        printk(KERN_DEBUG "splitting index node...\n");
                        fd->bnode = parent;
                        new_node = hfs_bnode_split(fd);
-                       if (IS_ERR(new_node))
+                       if (IS_ERR(new_node)) {
+                               hfs_bnode_put(parent);
+                               fd->bnode = node;
                                return PTR_ERR(new_node);
+                       }
                        parent = fd->bnode;
                        rec = fd->record;
                        rec_off = tree->node_size - (rec + 2) * 2;
@@ -474,7 +487,7 @@ skip:
        hfs_bnode_dump(parent);

        hfs_bnode_put(node);
-       node = parent;
+       node = fd->bnode = parent;

        if (new_node) {
                __be32 cnid;
@@ -508,9 +521,12 @@ skip:
                        fd->bnode = node;
                        return res;
                }
-               hfs_brec_insert(fd, &cnid, sizeof(cnid));
+               res = hfs_brec_insert(fd, &cnid, sizeof(cnid));
                hfs_bnode_put(fd->bnode);
                hfs_bnode_put(new_node);
+               fd->bnode = node;
+               if (res)
+                       return res;

                if (!rec) {
                        if (new_node == node)
