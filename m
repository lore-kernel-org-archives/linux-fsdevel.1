Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550865;
	b=DgmsDGIjAbLy1ludSmbmnkei/urogflNotpZHHUnwKyMcyhNPZ8aRNRR/LXyUJhf0jkB
	 KLNg1aXXwCBEQTJX3QinHVNAo8o+TQ2Xr30pvHr+NGanNe5TzxzdH3M+qvLW4mayw1vEY
	 L8c4Kf1+db1puLHn7s0Ux4g94p6HumfiS60to7KI/NsfJhzHJ8/J03ESyI6HUo/R3oXiS
	 Vm6hqX7IIaXb4QlXqS0ukM0MfNiu2hYgzhtf9BJZfkO+gNquPROsVHQTLy5I7M5xdty/a
	 OcbouULg98LT+RPRppYBsZelAbOz9oCjIpwxdRDPdT4ZJYOEgRv5T5p3TzaLopgnlIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RmraRFsORPqBZdVGy6qOLVKBJCMkB+cX244nyrHTdtA=;
	b=HHGH+TOEtNBlLT4yraxRzR9YWJSF5kSTxchxJ8jwlUEr828xZuX7dMLuHrXhCuIREvcv
	 PTCaFxZriYWTzS+vVYsh/iYnGfUEndnjDrnlVNjC4QnJWD7QOxSJOWHy8mTMJW0hwORWw
	 emX3lx1I8jACXFmMaiAD+Mac+B2beRaU2lSAV0ZqixVuSochr6YEWj6+1ZP/oOl1sJhFA
	 q6SyYjK/YWZ7DcgXLLS1SjjwS0boXjA5ko9OjVqI8XNMlq7mx7TEkkbBORUU9X5dGjc41
	 WF/alh+4gEusePlMz0V+wk5N0N5+ew98jwj1MKcYoJoxbL42igfQufIXojGa/xill6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nJ6kpQ98;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C08DE606A32E
	for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 23:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C08DE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nJ6kpQ98
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1777172c88.1
        for <linux-fsdevel@vger.kernel.org>; Thu, 17 Dec 2026 15:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797550864; x=1798155664; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RmraRFsORPqBZdVGy6qOLVKBJCMkB+cX244nyrHTdtA=;
        b=nJ6kpQ98wFwRoXEhSvfr0UriOgbV6RhwDV9XR2UxRkWNujukgvg58mZefDAyJc8/IU
         PQunco/qcAxFWO6XQ3LaxuWj8zhB0ynSL3esuDk1eXSLVEtf7rFweCr8jykskKFCRDag
         YIRz0YByCr5feFutcrJq5J0G+HDtI3o+ZFj1sRKcI0kOsItyXMPVFksSqtPl59roqJ28
         nY4kpZTZ2z7zo++N5rEEK/9saBXOfooMRSOCvFc0/yZLl6NLgd31qYbxUacHPGvy+77g
         W7o7ptWJJpPV7siYG/2q+NL8R3AunnxfyG76KwMfoyekRNLEl8PI4uURNZAwqBFtUTEp
         3xeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550864; x=1798155664;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RmraRFsORPqBZdVGy6qOLVKBJCMkB+cX244nyrHTdtA=;
        b=EgpA1OtV3UXULIgrCkMmFo+o6+JMC17xVk9HJLmy/7XR/w8yBAz5F0wyCKuXtcrp4I
         D3L3Uu2KM0Ea+CGFiHNIPBsP5yBedNQMuiJpZ8CbVfrzxxba157IYQObDDY5E/UFTTWC
         acBy6Cot0gCvT2kudK88GkV8dCuVHNzB5wSyaoSq8ox+0iGpfj6d1k06BiyEs04Z9Qy7
         ypcgJTIUBGCza5gFShHn8nu1BlehIkqN9eEn0AeuuVceS3CIP3r/PzRvHlZzq1Hpcluq
         2VsHR1W7Mgu6J6nlLoMaEq+8MHjKgWol7w35OSgoaSeVCGorZ7wHhurgTKXYCwV1zO0H
         6gzg==
X-Forwarded-Encrypted: i=1; AL+hErFveYjA6V4r5z8I0giqSKtBccvSfhwnst1xEhmn7Pm+0QpA8UMB99AJ4UoEx2POBGbl4w86GrYkNFUzBGWK@vger.kernel.org
X-Gm-Message-State: AB4q+uGyP0+wKr9WjFtFuOyFMsdS+iuTEL4di78pdPLoGsf4022gTMdH
	HPTkuURpEbV5yQEslakxKnYfZARoZLoHzk/XsxVnX6900aApRqg+ywP+
X-Gm-Gg: AZFdTZc4rzyLNQ4lBVfcf11aLZ3GPzzNropC5OrRDvJRYjUHVXDp9A+3kOgQc2E42Hf
	njMrz2X1TBw60KkCtbCUQjVBAgR7lzI3LI7Hf8NhxI0fVlSWdLeIQHaEbwj+HcEYH66OvWqd8rA
	JnAxluxjuQstyUDcg3UZAxcj4MPjcSfhXbWEEKvWEhdBx6dEzP09mP5G0a3Hb+c71P98KMXe2DH
	ds/94Mtdo5LdykTYSrZrdQgtNcGsDbdnlXn+q2TIvog0z9GcU8ru9ARDuA08wgEAEW/DdzIyIfM
	Ve8KWxude/Os+4ApWM3RHj6NV0Ayf02QhvTGhlwzF/PD0KOXaofguH3HvhrFJgMYmbbfeRFdMET
	R0I2LNJjvaefHCdp2tZ4pRVyulM32uPXOfnRvNJFNKqrM3JqcHioYcku+kWcVK1ECZDQ8DKXYsj
	4mS2gbgtmakxZ4p+XYIAEdySGFO/XkckR04xrWzggUdZGfrU/6GivBkAGuOb28JuX5SfxRe+Pp0
	I45DPsUVQq9SJMmOVVYxXQHGDBD1Oc2CB/iB7ZU/PCJZtk1a9Vq+crdiYWE5vQ7AwsN4gaBBNuk
	Wi/h102NhF1y86t9agqkTabADTZA0tkiNKbVuEUQ4CJc+JtgqIKsmCTKd2c8aoDQ8I5ZhgfytvC
	HEaeQcCRVMaFJ48GkKoogWCSogQzq
X-Received: by 2002:a05:7300:a145:b0:387:4c40:b7a0 with SMTP id 5a478bee46e88-38a725b3710mr4172747eec.14.1797550863719;
        Thu, 17 Dec 2026 15:41:03 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a77fadeffsm5002586eec.29.2026.12.17.15.41.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 15:41:03 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Bernd Schubert <bernd@bsbernd.com>,
	Joanne Koong <joannelkoong@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: fuse-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Luis Henriques <luis@igalia.com>,
	Pavel Begunkov <asml.silence@gmail.com>
Subject: [PATCH 1/2] fuse-uring: reject interrupt-bit replies to COMMIT_AND_FETCH
Date: Fri, 18 Dec 2026 07:40:48 +0800
Message-Id: <20261217234049.29580-2-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
In-Reply-To: <20261217234049.29580-1-fanjingbo1@gmail.com>
References: <20261217234049.29580-1-fanjingbo1@gmail.com>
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

fuse_uring_commit_fetch() looks up the request by commit_id before
fuse_uring_commit() calls fuse_uring_out_header_has_err() on the
userspace-supplied struct fuse_out_header. For a reply with
oh->error == 0, fuse_uring_out_header_has_err() strips FUSE_INT_REQ_BIT
from oh->unique before comparing against req->in.h.unique, allowing an
otherwise matching ID with bit 0 set to hit
WARN_ON_ONCE(oh->unique & FUSE_INT_REQ_BIT) and still return 0. On a
connection with negotiated, active FUSE-over-io-uring, this lets the
daemon trigger a kernel warning (crashing hosts configured with
panic_on_warn=1) and have the malformed reply accepted if the output
payload is valid. For a nonzero reply ID, a valid negative error such as
-EAGAIN bypasses the comparison with req->in.h.unique and the
interrupt-bit warning, completing the request with the supplied error.

FUSE_IO_URING_CMD_COMMIT_AND_FETCH does not support interrupt replies.
Reject replies with FUSE_INT_REQ_BIT set before processing oh->error
with pr_warn_once() and return -EINVAL, remove the WARN_ON_ONCE(), and
compare oh->unique directly against req->in.h.unique. This completes the
selected FUSE request with -EINVAL while COMMIT_AND_FETCH continues
fetching the next request as usual. Also clean up two stale comments
that implied fuse_uring_out_header_has_err() stored req->out.h.error
directly (fuse_uring_req_end() does).

Fixes: c090c8abae4b ("fuse: Add io-uring sqe commit and fetch support")
Cc: stable@vger.kernel.org # needs adaptation for 6.18.y
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
 fs/fuse/dev_uring.c | 23 +++++++++--------------
 1 file changed, 9 insertions(+), 14 deletions(-)

diff --git a/fs/fuse/dev_uring.c b/fs/fuse/dev_uring.c
index 460776cd6..c3a0e9dc2 100644
--- a/fs/fuse/dev_uring.c
+++ b/fs/fuse/dev_uring.c
@@ -615,7 +615,7 @@ static void fuse_uring_prepare_cancel(struct io_uring_cmd *cmd, int issue_flags,
 }
 
 /*
- * Checks for errors and stores it into the request
+ * Checks for errors in the out header
  */
 static int fuse_uring_out_header_has_err(struct fuse_out_header *oh,
 					 struct fuse_req *req)
@@ -629,6 +629,11 @@ static int fuse_uring_out_header_has_err(struct fuse_out_header *oh,
 		goto err;
 	}
 
+	if (oh->unique & FUSE_INT_REQ_BIT) {
+		pr_warn_once("interrupt reply through fuse-io-uring not supported\n");
+		goto err;
+	}
+
 	if (oh->error <= -ERESTARTSYS || oh->error > 0)
 		goto err;
 
@@ -638,20 +643,12 @@ static int fuse_uring_out_header_has_err(struct fuse_out_header *oh,
 	}
 
 	err = -ENOENT;
-	if ((oh->unique & ~FUSE_INT_REQ_BIT) != req->in.h.unique) {
+	if (oh->unique != req->in.h.unique) {
 		pr_warn_ratelimited("unique mismatch, expected: %llu got %llu\n",
-				    req->in.h.unique,
-				    oh->unique & ~FUSE_INT_REQ_BIT);
+				    req->in.h.unique, oh->unique);
 		goto err;
 	}
 
-	/*
-	 * Is it an interrupt reply ID?
-	 * XXX: Not supported through fuse-io-uring yet, it should not even
-	 *      find the request - should not happen.
-	 */
-	WARN_ON_ONCE(oh->unique & FUSE_INT_REQ_BIT);
-
 	err = 0;
 err:
 	return err;
@@ -1168,10 +1165,8 @@ static void fuse_uring_commit(struct fuse_ring_ent *ent, struct fuse_req *req,
 	req->out.h = out_header;
 
 	err = fuse_uring_out_header_has_err(&req->out.h, req);
-	if (err) {
-		/* req->out.h.error already set */
+	if (err)
 		goto out;
-	}
 
 	err = fuse_uring_copy_from_ring(req, ent, issue_flags);
 out:
-- 
2.53.0

