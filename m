Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797458872;
	b=Vh4alhuZd3xol/8I7LWiQZp2hdvy2zzvF90vVrcaA5ygyDui5K5dC2vixilzoiL0ycVu
	 4oAK2E/3zl1AYTPykZyyky6ThBGpcLBc4un+6R0sFIjuteVpPz69c1ng328tOV6jYhp40
	 rCB/BSnj5ZY6iZ29LDxtgE6irKRTtGG2mqRUGwjf2gTaoG/2ruodwDK/RteNdeZXZbhtz
	 FE0obukPCq7OWTpRL56zNrEcwXS8jkh6F4YflhXzgF+wdEbrfDayNndS/N8NOIRAwNdQM
	 yP9wHMrZ7nZNYmZjtblwBy8Ls9vLCURxTXA9uXDaD0yJiWTNQ2odo/rnhuU4SgxORLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458872;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PpDplbJg1Z5fIv+oEd79fizPVGvHlzI9oNzX0wtLzpo=;
	b=eAygjbnhkP886c3mqyB71v4xVQ8dzk7n9yUe3kPw5KrhQEGZ3eOHAQa+7RNhn8PI+xBR
	 PIZ4RAw/Wc8fVWi9Xc5ADfCe+8CjFSX2yDk1zhQS9O9VqWh4SlgHjfFSqysud+5rhrXxD
	 zoZ942p8PJU7N9Iuz/9wZvc+IVxEHDjeZUCK3rMci8nqltzAhhIlPOg3GUgTdbfyyFedw
	 F2LsQ1vgZqZ4u+LCkXKMUaqGrNIaIhrGVZiXxaW4hFW1dSsxTQ2luau5a5TjPoJCbEqJ3
	 IXhwWDIP/2SDViEqQsksfTvwk/r9QeGDQJe0BZl4X2PV91knQVydqV6WaIl3Y79W8QQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VzX2SiqM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22649606A6A0;
	Wed, 16 Dec 2026 22:07:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VzX2SiqM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797458871;
	b=3gbDI9gYO+gBUB6pEvBj5DLDYEtFcgUF48ibnmTreOUrf9nCR9qvJ3y9LuGUe+hnKiBs
	 e9zvvanv4RkM7QwEqqSVDZmRNN4S20l9ULqtCArBGAYTdq1cP/Sr4I809rQCZjeDTHuwi
	 rDvjWn3ylU+uvr0IHfr9hq+M9p8YZBjavY14MVUB5VeRgtEjaSMFKoDT2KbEc/ooWXpq8
	 w5bzqs7OPBrVhF0g82Df3BcAwuVEjXX0AfKVbnJMKPTLBvLNLc3iXGHkj5LJjbElHtPwJ
	 ZPweTM8V+HdMKWKobGH1nKwQ2LnEtVpMzgdIYfSnLK/+Rz0yia7bAdQokTvck0MlSBQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797458871;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PpDplbJg1Z5fIv+oEd79fizPVGvHlzI9oNzX0wtLzpo=;
	b=yeP533MGRzkc9NTf7V4bpOWNvaU2lmjI4BYryh1aFi+FNTP/wjDZEQccNY8ZU2CQn42p
	 m9Y38wXOkIUvmP+o1CsFxqMeGcYf7pfOh+sc+pPu3d3MjIc2kyhV7xVuqmvIw6DYO6jI5
	 tRaNVnmTq2Bd10ff2jMgJY61FoeNj7NN1QL6qpXRFnBAXhsq3IalN2x4YxEpNalAmYKb9
	 e5w6SP6kfxD2XVPYTcC5n7r40eWyVQH6RqFTNEc52ejroLUnhPoQOe012k5AluKH+nkgr
	 XNGrCcdiKABFzLeGDXITktBjUryrid/JE2MJv8WO2EibcBqFTwfkSQEUeOm79Ail5jw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1A9541F01565;
	Wed, 16 Dec 2026 22:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458871;
	bh=PpDplbJg1Z5fIv+oEd79fizPVGvHlzI9oNzX0wtLzpo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=VzX2SiqMpRidJO7+MIEb6SGPAatnCQCSRL/2O9AFv2MvxWYmesR6TyucWIccZvP+W
	 RYrYmNZHThspEv0MAkFwWIGtKP9diUPanlngLudA0oEwfHRO5HecH1lkUdtO7+a2OI
	 x4SZJc1fNX7xYJwoCpMuGL/4Le6rsSb64SRWo33j1j8UrWeYcKk1iCsVSF3AkNL7oh
	 43Ihe79/GYFwZNC3/l9hNzVTZd/3lyr3tT3U/SIXwTsLUU44HayDR8dERhxRLj5ulF
	 TVQGXdgppk8BdeX214Lo4ZO9ApKxdF9SW4z+54UC+xVDU1FT498eQuENx78SX14Xg9
	 V9a/9Uvvqnf/Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9C6AC54939;
	Wed, 16 Dec 2026 22:07:50 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 16:07:51 -0600
Subject: [PATCH] binfmt_flat: Zero the decompression buffer on MMU systems
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-kbug-l2907-v1-1-6a5b0fe7d0ec@gmail.com>
X-B4-Tracking: v=1; b=H4sIALYLI2sC/yXMQQ5AMBBA0avIrDVpR1LhKmLR1mAQpEUk4u6K5
 Vv8f0EgzxSgTC7wdHDgZY5QaQKuN3NHgptoQIlaodJitHsnJixkLrQtnNQGjaIMYrB6avn8ZlX
 9O+x2ILe9B7jvB3DWABBuAAAA
X-Change-ID: 20261216-kbug-l2907-6b9c06a2a1e3
To: Kees Cook <kees@kernel.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
 Greg Ungerer <gerg@linux-m68k.org>, Nicolas Pitre <nico@fluxnic.net>, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797458870; l=1982;
 i=zzjas98@gmail.com; s=20261209; h=from:subject:message-id;
 bh=BZ9r2iCX05zIxFb0gDihy+RtxIYqGP6fM2nP58KdQOk=;
 b=wuqtQKRDqsBF7jn5Jwucrqj3brG/SWAgSlsOwaQS3MaWCE/vW77a6maJ1ztupsByXWVQ7iuXS
 t3EY6RKkAGLCPMveNNSUkD1yLovJAdQ9efj3ypUpSfv6u1dkrKHZ7RC
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=HjBxYGLAafapgD/ZkFAPuZPQft4Em3KsG+24pbfhdm4=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261209 with
 auth_id=1816
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Reply-To: zzjas98@gmail.com
Content-Transfer-Encoding: 7bit

From: Zijie Zhao <zzjas98@gmail.com>

On MMU systems load_flat_file() decompresses ZFLAT binaries into a
vmalloc() buffer and copies the full size given in the header to user
space. decompress_exec() does not fail when the stream ends early, so
the rest of the buffer, stale kernel memory, ends up in the text and
data of the new process.

Allocate the buffer with vzalloc() so that the missing part reads as
zeroes, as it does on NOMMU.

Found by a static analysis tool.

Fixes: 472f95f32d5a ("binfmt_flat: allow compressed flat binary format to work on MMU systems")
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Not compiled: fs/binfmt_flat.o (does not build with allmodconfig on
  x86_64 even without the patch; it likely needs another architecture).
- checkpatch.pl --strict: no errors or warnings.
---
 fs/binfmt_flat.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/binfmt_flat.c b/fs/binfmt_flat.c
index b5b5ca1a44f7..99dade454c42 100644
--- a/fs/binfmt_flat.c
+++ b/fs/binfmt_flat.c
@@ -633,7 +633,7 @@ static int load_flat_file(struct linux_binprm *bprm,
 			 */
 			long unz_text_len = text_len - sizeof(struct flat_hdr);
 			long unz_len = unz_text_len + full_data;
-			char *unz_data = vmalloc(unz_len);
+			char *unz_data = vzalloc(unz_len);
 			if (!unz_data) {
 				result = -ENOMEM;
 			} else {
@@ -655,7 +655,7 @@ static int load_flat_file(struct linux_binprm *bprm,
 				result = decompress_exec(bprm, text_len, (char *) datapos,
 						 full_data, 0);
 #else
-				char *unz_data = vmalloc(full_data);
+				char *unz_data = vzalloc(full_data);
 				if (!unz_data) {
 					result = -ENOMEM;
 				} else {

---
base-commit: b36b990c50b1f581b9a7f35ae256f5542415fa69
change-id: 20261216-kbug-l2907-6b9c06a2a1e3

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>


