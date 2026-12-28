Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798477188;
	b=gyEzEXYOJLR93Yu+NJxUwPvIA5seB1NukX1vIuUeVrBXvjmPxhKDifmgLN8g+3xva3vo
	 SXiyD+KUOzu4zxhDN6Rdp8X5LnIqXUCYOdUzID7qPAUddnArArTEt6pDDTWTwP2JPhuxu
	 y76GrTxJc5OWwmKmovIktD2GnyFEd0w7Vbswd9mMKgzm/aOTklnG+ig7CHIU3tQUYmqNs
	 IDO9jmGLS+Jc0asYjb/IAYVAfiw7NSfdCwXn6gFRsJIlS9T8J43kQ5NQZnZDNLL3n2PL0
	 Cejx3hcDWTqdiyauR4ASK8O2V+XKoW9+g9PBWfEAhDJG8mY5hFYKzeaWJdn640UC3gA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:Received:Received:Received:Received:
	 From:X-Google-Nh-Sender:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=qQExa8GzO7HFazTHijuAhAPnAlnN2hupFstrYleFxPU=;
	b=jDDDcNezelNbmoz4XwJzLUJOtEHoOFSwta+ad8IicubE2hHMoOuMUkt9+XLNWzw1osLF
	 D1DNEqjkUIxCD49+ksxXzYa3eCrrENzrSDf8oeHQkwLbEh6mQZPPumrKiOI/sfg50pxLs
	 F+mtpJuOBcSkJAakwcuF7tBSD5D70rCMW5eH5zCQd/6/KPRr25azGDRWpnxBAX5X8Srw6
	 nxYE/jwMBm+6T0dGautX7RCJWF/cKrSIxI/LTDm4gA8ZpQebDrWAyBEmpIPizz0FfX6ZG
	 dBAj02TouaZ7y1L/rDsVQ62otfexKQFW+MUqcoIY7fL+zJnMadxAc6rUIR7ZDaoHlLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IckgOinf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD25A606A31F
	for <linux-fsdevel@vger.kernel.org>; Mon, 28 Dec 2026 16:59:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD25A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IckgOinf
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-930c0f9c1b1so757110785a.1
        for <linux-fsdevel@vger.kernel.org>; Mon, 28 Dec 2026 08:59:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798477187; cv=none;
        d=google.com; s=arc-20260327;
        b=BSJd+ZeEB6ywoeHe21l5gN92uuS2aKPtBn3zYS8SYMN2ZJrje0dt4hbs9fkkdJCUWr
         DGH3NFdCxK/19jrlSdar1Q671avgRTpvkzTg10PUPUNbkPdBOOr2oXAKrSCC6yoKpvlJ
         laLFzx+aBIB5NFAF+o69LHuFutKLj7lRa29c/la1TDlXs58gcLhZtv3mk+d0FSpKv2UN
         nI4pGx0vP/lgS30Ar0i68tJHwd+0P66lLRD+oPWjSxTJGgXrlLUXINhCFyTvv5E/ak+B
         vYpBTerHGYNL5oCd2fKCLqZRfEBGdixS/mANdL63pTCWckgeFsS/UvZ4AfG+SipcuLOS
         3wmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=qQExa8GzO7HFazTHijuAhAPnAlnN2hupFstrYleFxPU=;
        fh=nOflQnO6cZHOu2f3T70ibWp8zH2+pDC4XtFC+TMiYTQ=;
        b=NGWXxHNCDxfGAkCJpCdu4oRnxvG1mRGSO9uBeWUQaKawICHfTac5xErm/XL7k/4ljR
         uC76aC2sxiChhYCteNHiajtm1OxRsH3RiHUFHHWgGxnvlkFGPcOnX70Z0FGyGCVsb022
         3BQ1YD60Sio6p8ncsNz0w40qXqZlIgjc31DhjAYTLFEVU4ainFRtE6JBMr1iJaqDgZk+
         meDBtmWaouPpTwtNCBAD0U2b1tErExIKG/pwxQttjiTVag75NA9RVuVBTlbFAPZZQ9Cp
         wqWuYyF+DGaopiSeEgxqSgGXD9Uexkxvvp4iAF0xZTP1sbGdpNoeJPmKIcSHQfv8+iyi
         t6Dg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798477187; x=1799081987; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qQExa8GzO7HFazTHijuAhAPnAlnN2hupFstrYleFxPU=;
        b=IckgOinfnVXP46XiBC9z7JPNP8m/lHpYCyqZtyA+GcmnA5o+CwpsEX03HFab/5f/kG
         5OuOuWOehasCDT5nJkwpvITgTFBQN4iCtKKBvzCVuMVEJ8ujNaPLmycQtymhk/BgjXzQ
         CrW0zt9xvRw0dY+OdmrlNLqIOHSVVwjKJO6utV7nSyqLlre2zt/nAErsoZi2Q8qr9d55
         ddlyjfRKCZZkLJeft0rz8jcsHvsMZyj1c+ProYJVo8wie4HWYCXn+37nwIugSbwBN7qe
         TGPC+98iMbt2ktwjPq/vHoZje2r3ZaalsmLXTtpEcppxOAGvyM14jCTJUw7Wq93LtFpo
         jeSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798477187; x=1799081987;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qQExa8GzO7HFazTHijuAhAPnAlnN2hupFstrYleFxPU=;
        b=TlhUnBD6f2SAtLNVt0k+5ky5Izh6kA1FiaBswwtFb6HKiST6g7aNmcHnjDja2l4DY/
         9ixzya0hK3gTeJ1dfr3tghieavKw7g/y7zYuOrz1c0caXI+h8vMdPTnPLA+Rb5wveYnc
         xU6E2IVdg61Hk82SHlacnpuuV4cs/B44SxJivYNzB8IZUfY4lWVx+nsJ5z+lbAcPEb7/
         q6C8QM0Tzw0bATCPWyeveKQAX54dudazp9yyDgMcOZY+kpSsrE7s4qh0NQELlZNRn/hk
         Mwsb4Rh4Ukn/3gJ0/dkWpBeVf9e5mpQyKRh04hP53Dc303vF/6uyBqXx0CHw+mBZBPaa
         n2mw==
X-Forwarded-Encrypted: i=1; AL+hErF+Me0dwDJOIDGX9AftiykD83WSZvEGq2kOElJ6QkX0l2TXDZWAJpJXFxO5QpDdbAwn4yK61UqeXajJMelj@vger.kernel.org
X-Gm-Message-State: AB4q+uFaJJfsdE4QmTS3NJOMyr+q2DnKgWto8OYwZoHl9gv5qteufOv+
	M5RjiXCJNi94W+kwUah5VvtigJ8XdOoo3gUfaHDlVhERMJgDHV47BrplsUCZlXjCtegRy1Ttgg1
	XCGfvlMkNp/zXQNVQBOXSiAs+j6tOwF1gUZZDzSg=
X-Gm-Gg: AZFdTZc7hfSuF622FcqRPe4zRYZI/CwFdq1dK5GrJi9IS642va/f3nGGN3Tcu3gHL1H
	7iX6gUvUJlDltqA+kZFsPWxYUZK1Jim4ZMVF3myGJGkGv+5AduizHPOF2PolqXtP0I526xCQT+w
	lBQKGGmDgpigloGJSeai7xuVKAR9o1MoxQ+Lk8wF3B4u01DVwBIMvXKTuF1rI1kMxOmT00IyhGo
	dlPhyxlpytOvWcF+6Tqr5uoer543owJ4yjtwJPf8O8R6Aj7tAKDnHfmJWmcJ3UitPZHpkN5HefV
	8KOs/JcRCXX+lfU8benRXNHlss1euxAWOvLIZTnMxJkH9wYimfkvMNHfNGWqskiF0ZJy/p8lYdU
	/O1N3NeZPVfHRqiTVoMNG5o5dxKqMNIXuLZ/51gcdBz4Ow7i1YeGOd3KxNg==
X-Received: by 2002:a05:620a:2848:b0:955:3565:6e7 with SMTP id
 af79cd13be357-9562ac99be5mr3696016485a.36.1798477186663; Mon, 28 Dec 2026
 08:59:46 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 11:59:45 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 11:56:52 -0500
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:40:15 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:38:44 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:13:25 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 09:05:51 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 08:53:36 -0500
From: liu1298662399@gmail.com
X-Google-Nh-Sender: AW_J_UqEIkhYOITZZsRiFt3p4n7MHQ97C68QvQ8MmK9t9GKO6ObrA6Jp0Mu-eIBOimkiFJbRrZpkg6AMRk5Ep4c56QF6ypvWQdoPqpK_mz5sqG5kObk_-qKl3XM0vmtozSyw_eBBvu1ziUwFFN8x9f_uo8YrSqKYZ72q9MEUHArUctoAVgnjLGNKz5BL6eXdpMEwkp294QuojfZmwGVqkRVv2K19Xq0AAnzEaT_uyBiLYY1jYMb2nbFj3IAo4SwhFGLCfg
Date: Mon, 28 Dec 2026 11:59:45 -0500
X-Gm-Features: Aa3M54qravSl0cTz9q_tSpglZVD0pgVRiPts9YA7dmLEp1MY9r9-FBqEj0Vr1Gc
Message-ID: <nh-c58308a1-524a-432f-ad8b-7e2696f7094a@google.com>
Subject: [PATCH 6.1.y] exportfs: release get_name() file synchronously
To: stable@vger.kernel.org
Cc: cel@kernel.org, jlayton@kernel.org, amir73il@gmail.com, 
	linux-fsdevel@vger.kernel.org, linux-nfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Chuck Lever <cel@kernel.org>

[ Upstream commit 49184daab01674ca400cbef58ee101dba6dbbb9d ]

get_name() opens the parent directory with dentry_open() and
releases it with fput(). From a kernel thread, fput() defers the
final __fput() to the delayed_fput work item. NFSD threads are
kernel threads, and NFSD reaches get_name() through
exportfs_decode_fh() whenever a file handle's dentry is not
connected to the root.

On a filesystem with more directories than the dcache retains,
nearly every READDIRPLUS needs a reconnect. The deferred releases
arrive faster than the work item retires them, and each pending
file pins the directory's readdir state. On ext4 that state is the
htree fname cache for the last leaf block read. A 64-thread NFSv3
server under a parallel tree walk showed unreclaimable slab growing
by about 90 MB per second, and the same workload on a 5.15 kernel
ended in a global OOM.

Commit 5ff318f645eb ("nfsd: use __fput_sync() to avoid delayed
closing of files.") stopped NFSD's own closes from feeding the
delayed_fput queue but did not cover the exportfs reconnect path.

Release the file with __fput_sync(). get_name() opened the file
itself, read-only, on a directory, so __fput() involves nothing
that could wait on the caller.

Note for LTS backports: Kernels before v6.6 need the __fput_sync()
call guarded by current->flags & PF_KTHREAD, with a plain fput()
otherwise.

Fixes: 4a9d4b024a31 ("switch fput to task_work_add")
Cc: stable@vger.kernel.org # see above, needs adjustments for < v6.2
Reported-by: Danny Pidutti <danny_pidutti@hotmail.com>
Closes: https://lore.kernel.org/linux-fsdevel/DS4PR04MB9846BA3C16BC5ACED8B589228D952@DS4PR04MB9846.namprd04.prod.outlook.com/
Tested-by: Danny Pidutti <danny@lightningiq.io>
Reviewed-by: Benjamin Coddington <bcodding@hammerspace.com>
Signed-off-by: Chuck Lever <cel@kernel.org>
Link: https://patch.msgid.link/20261008140903.2784-1-cel@kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
[ jiawen: Guard __fput_sync() with PF_KTHREAD as required in 6.1. ]
Assisted-by: Codex:GPT-6
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Backport validation: A 6.1.196 QEMU probe called get_name() from a kthread
and observed the final __fput() before return after the fix. It did not
measure NFSD slab growth under sustained load.

 fs/exportfs/expfs.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/exportfs/expfs.c b/fs/exportfs/expfs.c
index 3204bd33e4e8..2ebdf2cc26ca 100644
--- a/fs/exportfs/expfs.c
+++ b/fs/exportfs/expfs.c
@@ -337,7 +337,14 @@ static int get_name(const struct path *path, char
*name, struct dentry *child)
 	}

 out_close:
-	fput(file);
+	/*
+	 * @file is the read-only directory opened above, so __fput()
+	 * cannot block on anything the caller holds.
+	 */
+	if (current->flags & PF_KTHREAD)
+		__fput_sync(file);
+	else
+		fput(file);
 out:
 	return error;
 }
