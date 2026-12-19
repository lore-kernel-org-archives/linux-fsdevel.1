Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698423;
	b=f3PE1SsCwaHkTkuQ3rFfo5VcTAh2jHtbkeas6JqJquBS3dSz1/44vJke+Hu9xHjKpxJt
	 Ki0iUCaqUxjxK+OK7hz5EJn2kMc7jPcUjevQCHMvgFQmgbn9scXNAy3PYmDQ6o8Ym4i5P
	 UgAi2GTWTPF2CqRrRoiz8l1NS9DYjTJVbI4V7JOoF3xQZ/Yc5xrD9ntAnRZFa8UFVtydo
	 sHAKt8htXTCVkjFz3rLTj08ZGkmxn4ezU+kw5x18mfcZQEM2Ii4SzycXlBV0QYgxRy3yC
	 G637e6aRlsbqx3HibArJcH3r0snFZ9yI8A+JNxmBgNsd3d3OsnuIoeLWlMC5beVW2wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hI6zR279gv03ss+I5IVfSJ5hQ6UfE4rFm8iVxyKh0f0=;
	b=ONGkEJnwEcEyDIPTMKwinRKwhOuUIOZRPe9sqtXSrT6GWAve+BLqPSDUnt4BJI4fj+Gy
	 RPAmyN0dT2OEPy7n6lD7IMLLTBZ4wW4I8mCa9rAXCcZYNWB16H2h+HIKg+XaSBvclgIqw
	 Flxxzp23TyLZ9EEx0G/jfeKvvx7U4CuEPnNEZQrDVwJLF/+WZCkJ0a4Y6rp4KcNGosz4/
	 NDagbxOgzTOBn5qj6nyuSLds8moejt/0+7KnMvA/ThOF07nlHCyDFWaHs0QwQQ+9mBfIh
	 B0EZFkyFh1mGHW+NBp7w39+0EsX+PTIBUqQuXuGpFnGoLt2LzoQcwVYXe0X7rXyzXWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vTQorBlQ;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C00D606A69B
	for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 16:40:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C00D606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vTQorBlQ
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so1315655a12.3
        for <linux-fsdevel@vger.kernel.org>; Sat, 19 Dec 2026 08:40:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797698423; x=1798303223; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hI6zR279gv03ss+I5IVfSJ5hQ6UfE4rFm8iVxyKh0f0=;
        b=vTQorBlQIYsauo9UJCMX8Xyh2oxgGB7kAOoaw6Jrx54u0oH1sCcvqqc8A55nL4P9N0
         XTX9/FIj8sPYCYm/vzrmuK/kZzMCWePgJKkNVJRKI01zZqkikU0Qg2YNaQ3Xr3tdeuYm
         /d9V+WEkPTUnGfkjlwDRfJi4QY2c7qZwJvZZ6OTx8ZMcIXwrjO4pSmhvf3Zf151bIGxY
         cv2Wmj8xZZfpm7e2CLFrGTM30ODcihUZ6AZIFB9j//U5H7eCA44NEANbpbFgtSxsc6sH
         er7jRzEmIbwNIqwOomnAItVpTp34sVU76qZA+JpVObs8lVYIJhrlOE+EntG0uSoeTJAw
         95OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797698423; x=1798303223;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hI6zR279gv03ss+I5IVfSJ5hQ6UfE4rFm8iVxyKh0f0=;
        b=N5HzUIceXMSU12D9rSC6Ej46JRa3PfxJLxRdlGRvIq87cUQ+MVe8rtTyTDdFPblWxE
         BWHZDwMTUWyWk9IblZKO5v5SF2RecxIyll6XAKvB32xyva5Pia/BFn+90y7EUasxl/42
         dLrf3NGM+r5DxkYE3hDA2u+xqutyFM2q5a/AJR+7yMq00BroC5VY+eipvHhXonHkf1Ug
         oqCWNdDgW4ZGp+vbj6oR+neMJqSIoJEXdaHXsP/5jKHrucYOO92GCtBlhfUUvFy0NByS
         9Bpa6HvQQ/C5jwbysjr58CFdxufagXkQhkI/rXQg6sZAXCelmgF5FEhcIZ0lIRZxy/if
         44Kg==
X-Forwarded-Encrypted: i=1; AL+hErFwMS3rYJ7/dt85ANr0evAl+vBRAf/O8nzSTMSvEaB3ZV8iLkBDdnegsES7OErOlJzOQpuhPwd/pYYYiKrI@vger.kernel.org
X-Gm-Message-State: AB4q+uHWchiheZP7891aL1Bgi0JUfBR1x3VhMVQdnfENOB1hLBZUylTT
	EBinLMA+iENBvvk7XZsaxTiIMNDeJwMdWooG3f827DfNGYHAJIrurrqBAZxj2zze
X-Gm-Gg: AZFdTZcg40rZ67fmqKR/urKx7NmP/RA3bgWccckcn46XE85isxXb+8s7LKHAiHslKd9
	HZuLYjYFLNDVFqp4zBx0Xn1jrp15THvX5LwUt4FLnZu1GGofrk88he6f6w1MbMfGPkQf/JLit6i
	ETOppGFCyfsYWpa8OitJBQkOnwAP7fBcArJGsoJdb4VYT9swxtC2e6ZQM1wnfCnRNrP8APuU4Ty
	N9veY0Ae9qahE+D9jDZZNEaE0ucL2qZPugK62AhkDrmjDatpe3z2ia5GFdpJGXQrIP06Pc475th
	olZtXGHgQjvYBJXgS78Hoy4kkWUqoBxhYrAKFykhXeqLgALEJAEheL85tE4xg26hAFjlA9nnjNo
	geJ9ANhZBi+Qmb5U7Pm6v1LUspCqrWcOPfkEHxHbGzkWf4fuIw9apE/8rajz04oPrqP024iBipe
	iDAlbMzgk+T/PRO6TDTVQzI/oXarqYHg8DM+TyuVR5tF119lMxBHFZJbEhArVtTRqRHemsM+Rbd
	BgR8az66k4sTmjflpavHqEWgKWPaB7TG4IRuadLwhkh2CVISQWOGtnPRwlz6fqedtOiurZqSvvb
	CJGCjmRP4L7p+EJ1eF8xqsa9nf9ZB5m8nkVzBQLlEHWYSjEMyANPlAUi7Ktui3eAaQJdouGUxR4
	=
X-Received: by 2002:a05:6372:45b3:b0:425:18ab:c430 with SMTP id adf61e73a8af0-42cb3a8eea0mr1895371637.10.1797698422899;
        Sat, 19 Dec 2026 08:40:22 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41ce04826sm1918204a12.0.2026.12.19.08.40.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:40:22 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-afs@lists.infradead.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 2/2] afs: check afs_sleep_and_retry() return value in afs_select_fileserver()
Date: Sun, 20 Dec 2026 00:40:12 +0800
Message-ID: <2f43cad2a65d89993ec77a85c8a221fb4476735f.1797697006.git.zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <cover.1797697006.git.zong.carry@gmail.com>
References: <cover.1797697006.git.zong.carry@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

afs_sleep_and_retry() records -ERESTARTSYS and returns false when an
interruptible retry sleep is cut short by a signal.  One caller in
afs_select_fileserver() checks the return value and jumps to failed:,
but the other two callers (the RO-volume update retry after
afs_update_volume_state() returns 1, and the no_more_servers
AFS_OPERATION_VBUSY retry) discard the return value and jump straight
to restart_from_beginning:.

Although rxrpc normally rejects the subsequent call with -ERESTARTSYS
once a signal is pending, discarding the return value causes the
rotation loop to tear down server state, start another iteration, and
occasionally emit an extra RPC on the wire before aborting.

Check the return value of afs_sleep_and_retry() at both sites and jump
to failed: when it returns false, matching the existing third call
site.

Verified on v7.4-rc5+ (d14d00a5fea1, with CONFIG_AF_RXRPC_IPV6=y) by
sending SIGKILL during a VBUSY retry sleep; compile-tested on afs-fixes
(d748d741920f) with KASAN and -Werror.

Fixes: 495f2ae9e355 ("afs: Fix fileserver rotation")
Fixes: 453924de6212 ("afs: Overhaul invalidation handling to better support RO volumes")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/afs/rotate.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/afs/rotate.c b/fs/afs/rotate.c
index 32c8fd1568c5..012ab5fdf81b 100644
--- a/fs/afs/rotate.c
+++ b/fs/afs/rotate.c
@@ -197,7 +197,8 @@ bool afs_select_fileserver(struct afs_operation *op)
 		error = afs_update_volume_state(op);
 		if (error != 0) {
 			if (error == 1) {
-				afs_sleep_and_retry(op);
+				if (!afs_sleep_and_retry(op))
+					goto failed;
 				goto restart_from_beginning;
 			}
 			afs_op_set_error(op, error);
@@ -685,7 +686,8 @@ bool afs_select_fileserver(struct afs_operation *op)
 	 */
 	trace_afs_rotate(op, afs_rotate_trace_no_more_servers, 0);
 	if (op->flags & AFS_OPERATION_VBUSY) {
-		afs_sleep_and_retry(op);
+		if (!afs_sleep_and_retry(op))
+			goto failed;
 		op->flags &= ~AFS_OPERATION_VBUSY;
 		goto restart_from_beginning;
 	}
-- 
2.49.0

