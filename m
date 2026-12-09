Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856370;
	b=SGj0SgJjtgSgajn4TRMo+X+CRDtBkcDJDyij4FYZsDtOdguWw9zvO9x23j+uoTql8052
	 J2zLLIZaEvg9nhkTx+VzJqd1+3sbwauQifyQGb0dJVQBHfC3WPhKeE6ABS9LKdgwAXz+Q
	 YKaJwESgC4h3hPmjU8RS9+ZNJqiZZKQNY1sjeIfzSSmkxxbYplzfivJXjZPeSdYLOBg6X
	 oww0WmeNbcYeQ+NA7w4CEjXWL+cBfxeKvO+oqS+3VktMRK/lAiBvXYzCyVfU+w1UnLUaV
	 ZbnE6pa4OTWiRWKjtX7bv5uQN7np0CKIBzbLBTwEuKV3YNHtSJf8Bk2fZwTfzwL4Hlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yEgWxcuuFImJyPsc8hd2nWHSUEu/6HuEfzAuqZC8R0E=;
	b=taFfJYhDGOQPWUCKE79NEbpO4ieMZZKOo7WGv5uRlJ0HdGzaRt9HZ2lYcWhvjaFc8iQd
	 3RC9yCO12GMAshlU9EAmdPVQr11yXyOsrpjE73W27rXolAT0Uj7B4m34UiMI8oNrxy81p
	 DJEJ3YR0o014BVqjYhzLF1UomC2/Eyplot6dfhGYxjBTO5JKe0dZTOwjHcE0dwKAhfprB
	 qDhWy2S3QAo61+HDkL2xKGsedcrEqgIGBWwkkz/Xa3x5kVGJdJJbpKoxT9yKcUZA1PTii
	 UQowU6VG7vzUQFToiy5ChgOtzqYsYv2MtslPOC2I595Yh2KQ93mtfxXH/mXiGf/be7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TYvNdjbG;
	arc=none smtp.remote-ip=74.125.229.4
Received: from mail-dy2-f4.google.com (mail-dy2-f4.google.com [74.125.229.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 806DD606A31A
	for <linux-fsdevel@vger.kernel.org>; Wed,  9 Dec 2026 22:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 806DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TYvNdjbG
Received: by mail-dy2-f4.google.com with SMTP id 5a478bee46e88-387362aa672so568224eec.0
        for <linux-fsdevel@vger.kernel.org>; Wed, 09 Dec 2026 14:46:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796856369; x=1797461169; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yEgWxcuuFImJyPsc8hd2nWHSUEu/6HuEfzAuqZC8R0E=;
        b=TYvNdjbG3F8ZAmPLZsFp7beb6IpYtLXPLrR1uvHAl2wasfGsGr6mw/I7aQSWnkeu/L
         IPEt7GkcuUtvojZTTzl9zqYcW0xSD1wqcVxLrhTYqGUhYVWNkjgjWDVH3i0tRkCTZIMy
         KEYilES2bc1H9kEh5DPJ+NeWtOTIO6J2tlXUtopo4kxNnq5ilHyIkl8NCBsmkkRgWSnJ
         fMT8s/Mk3kVqrsUE+CEmtXdnTTGV1I9C35e/4/tJVlXHtspN+0qeg+j9+WIVCt4zAMjj
         YVEgU1kX9ZGaB5bqFTUE+viFY7r72vgvZPo0fC2CgiSPKySaz4Xl9j7RJoHTurnDsuuW
         7pxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856369; x=1797461169;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yEgWxcuuFImJyPsc8hd2nWHSUEu/6HuEfzAuqZC8R0E=;
        b=zYnpZdLRNlAhJXda8gwoasPVDfXWcDj4EzD37WCLRmmC+rrhDQkgDs2CIYECU8Sm5l
         TZ25IWQvMu6d6fgYpdFKCQ4CvRP0Y1tHmResFh3ynkxTkIrEBOO/hk5tSOvzH5ch1dmk
         Tc2mFVrf8GPs3lAItNLnJsoCISLVVKYHQbkOJ3zSsCtoCPkiORDsZIRz5OFGjE/FN2F/
         l0du5i/pnTDQTZs6rGESddOUxJB6xBM2JvJXzaeCt/85lroErhjkKE7Xy/rcZrslmUWV
         ejjLGR6KxwXPvFUAGD3gRVOQh6/w2w95qWnnMiAjlJjV13ST9toVA01sj5CrIhc8zuHv
         Py2A==
X-Forwarded-Encrypted: i=1; AL+hErF0ZRQalr6ZlW60oIf0r7rm8U95BPdjZAF79XecgdMHZIZ8FbjKhMeD9vm2+qn34s/SRwQ671/DuT0sOVxp@vger.kernel.org
X-Gm-Message-State: APuU4Z/voO6/v6CR/rqshrYiKR3H6b7YCJRGLV1jSOK/qsoCZ9ckphmg
	vbrgUHuVcXErhf/iQpRLGfhEzDf3ZNYx4zJz9EIMbdtQt7QlDBFkVPeW
X-Gm-Gg: AZFdTZcO9+PfYjphA1hE3c1Hyxj71m9mBJRiBOyR2tPWA4OAAI+YmePYR4DtMSEPto8
	sLgDmIbuBKaYxDbpbEXOJBCxkmHQbvYj5E/62DqkPBKjA3oVd/gtj+ohYzk0Flve7JZHJyGwqbz
	MSIboytZTwaTE163xcn3Wku7kEdmA9CpuZf7ez0Zm5uUin9Qo+h82pVWbyfLTOY2GCNJFNyTNVk
	Z2RehgG62wbajelY2/MX1CJkEQfLkRdHDwS0yZ5W/4mFh9UZJUww95Z8uAgAznflvk5rzR0mwYk
	tDvzx9VzSclWZEHMDB4vAtsSkMig9x9cu4udkkAdAzU75AM2BhmSC4iemPGq/GpucS7eQHMBMSw
	NT6OASCLnlnRAvnlWPVlRoehwlrKaXY9j2GJ+1+Zgf2BoA/i+O3MkqCYPaKIbTVqYIJlUlemQto
	ffQBp32o7EzOPZQtGa2C+CKc2xPMVze5iFxJ2u2gytsnCotG/nrPIhHts3AOhepRF1WGjLHRopD
	2SCUKudDfvjZW7X46lI2j2Eg2muwmbrqXkBfsY5rBxqI48HwRcH1QjwCnnipj2aYMj+T+1DbMmm
	MVhHoypiqi4iPRVcYrdBk8RlzAQSk/SpGGrSmem5YPMdmjxg4FKGAb2LE/Ww1Jx97IQm/eL6D5J
	F4sVSz1UAGNMNCr867xFZqRXF6DlZpjJW3IzhFjk7
X-Received: by 2002:a05:7022:b1c8:10b0:15e:6541:3099 with SMTP id a92af1059eb24-1b5fe8139e8mr3306876c88.7.1796856369438;
        Wed, 09 Dec 2026 14:46:09 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe65774csm13683067c88.3.2026.12.09.14.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:46:09 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>
Cc: Jens Axboe <axboe@kernel.dk>,
	Dave Chinner <dchinner@redhat.com>,
	linux-fsdevel@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>
Subject: [PATCH] splice: also clear FMODE_NOWAIT for io_uring splice and sendfile
Date: Wed,  9 Dec 2026 22:46:00 +0000
Message-ID: <20261209224600.4033-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Splice holds the pipe lock around I/O, so commit 0f99fc513ddd ("splice:
clear FMODE_NOWAIT on file if splice/vmsplice is used") clears
FMODE_NOWAIT on a pipe that splice uses. It does this with
pipe_clear_nowait() in __do_splice(), which only splice(2) goes through.

do_splice() is also used by io_uring for IORING_OP_SPLICE, and
sendfile() to a pipe calls splice_file_to_pipe() directly, so neither
clears the flag. If either one blocks with the pipe locked, e.g. on a
socket, preadv2() or pwritev2() with RWF_NOWAIT on that pipe sleeps on
the pipe lock instead of failing with -EOPNOTSUPP as it does after
splice(2).

Move the pipe_clear_nowait() calls from __do_splice() to do_splice(), so
they're done for io_uring as well, and clear the flag on the output pipe
in do_sendfile().

Fixes: afed6271f5b0 ("pipe: set FMODE_NOWAIT on pipes")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/internal.h   |  1 +
 fs/read_write.c |  1 +
 fs/splice.c     | 21 ++++++++++-----------
 3 files changed, 12 insertions(+), 11 deletions(-)

diff --git a/fs/internal.h b/fs/internal.h
index 9580afef293e..843aa79d40ac 100644
--- a/fs/internal.h
+++ b/fs/internal.h
@@ -268,6 +268,7 @@ int do_statx_fd(int fd, unsigned int flags, unsigned int mask,
 /*
  * fs/splice.c:
  */
+void pipe_clear_nowait(struct file *file);
 ssize_t splice_file_to_pipe(struct file *in,
 			    struct pipe_inode_info *opipe,
 			    loff_t *offset,
diff --git a/fs/read_write.c b/fs/read_write.c
index d237393b9104..d981e6bc6ee4 100644
--- a/fs/read_write.c
+++ b/fs/read_write.c
@@ -1409,6 +1409,7 @@ static ssize_t do_sendfile(int out_fd, int in_fd, loff_t *ppos,
 		retval = do_splice_direct(fd_file(in), &pos, fd_file(out), &out_pos,
 					  count, fl);
 	} else {
+		pipe_clear_nowait(fd_file(out));
 		if (fd_file(out)->f_flags & O_NONBLOCK)
 			fl |= SPLICE_F_NONBLOCK;
 
diff --git a/fs/splice.c b/fs/splice.c
index afad10adf138..8e89a664285f 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -45,7 +45,7 @@
  * here if set to avoid blocking other users of this pipe if splice is
  * being done on it.
  */
-static noinline void pipe_clear_nowait(struct file *file)
+noinline void pipe_clear_nowait(struct file *file)
 {
 	fmode_t fmode = READ_ONCE(file->f_mode);
 
@@ -1270,6 +1270,11 @@ ssize_t do_splice(struct file *in, loff_t *off_in, struct file *out,
 	ipipe = get_pipe_info(in, true);
 	opipe = get_pipe_info(out, true);
 
+	if (ipipe)
+		pipe_clear_nowait(in);
+	if (opipe)
+		pipe_clear_nowait(out);
+
 	if (ipipe && opipe) {
 		if (off_in || off_out)
 			return -ESPIPE;
@@ -1364,16 +1369,10 @@ static ssize_t __do_splice(struct file *in, loff_t __user *off_in,
 	ipipe = get_pipe_info(in, true);
 	opipe = get_pipe_info(out, true);
 
-	if (ipipe) {
-		if (off_in)
-			return -ESPIPE;
-		pipe_clear_nowait(in);
-	}
-	if (opipe) {
-		if (off_out)
-			return -ESPIPE;
-		pipe_clear_nowait(out);
-	}
+	if (ipipe && off_in)
+		return -ESPIPE;
+	if (opipe && off_out)
+		return -ESPIPE;
 
 	if (off_out) {
 		if (copy_from_user(&offset, off_out, sizeof(loff_t)))

base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
-- 
2.43.0

