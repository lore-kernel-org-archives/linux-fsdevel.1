Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797984681;
	b=vy2inTxXdZJcWIEmQD71piVJwg+sllPlOr5Fjus8qgpGZTbNlwTpb6bWq+WQnA813th6
	 mIi9r5rBKOFlk5N2UhRTAH3KaGqJjtKlfJ6Igv4G1u7jAogtSPaJCZisECBgRItDK+9Pe
	 G+M15/QYw4zpqJhkae7iRV5ELYZS42aqKv2RvLc69spljD6L/ylyX+Ov7FQ4ethyG77u3
	 ob/3WFWRJsNGLXfemfrQ3hTH0gZmnQHjgSr2bah00oFBbiFWW/SsqxF7HwA0Cx+N2wNF7
	 0GP2pM3QW7xRiVeVo8z572zgZ1+C5mDZgypEDIu+gzFFGTrKpoSf3SwqLB3skDhJ80Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sGDdeql11lLsnh1Shzrt6iJRdGeNfOnWsgxUbeuM12c=;
	b=Y3n08WmYmXp5LpEpQQkT8vjqJO8XiAQvxYmDUJg3Pdxqhd4qDoiGGftDlFNJfQsJzP1i
	 RFCPmE2GXJ+uEN8vowe3qVrSSU0FIITD3Jq0ZPDppTtdm2umHp3PiSXTreixXvDoKdDqa
	 rFSWrLAx5qXnPt8TYlIPMf9varYNGvYFDqtA5HzwoKUtVfc6CdBoDOjmBJjS4RzhBuKiP
	 B0a4JGJwGJZgrsQao9MpZYXcK3xs8rlc7Psd9fFEiecRP5zk6tUdv4k0kstlnOajIBnPx
	 lK4X8qUchBpD7ste9ekHxBoFS18GwTc0gfaRXzpF/GTMmkQ3A78bvQVC8gdRE0Tzg9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mUBYS5M2;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCFE7606A31A
	for <linux-fsdevel@vger.kernel.org>; Wed, 23 Dec 2026 00:11:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCFE7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mUBYS5M2
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38acbc73b74so1612385eec.0
        for <linux-fsdevel@vger.kernel.org>; Tue, 22 Dec 2026 16:11:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797984680; x=1798589480; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sGDdeql11lLsnh1Shzrt6iJRdGeNfOnWsgxUbeuM12c=;
        b=mUBYS5M2di3phcYqQU3ngiS1T05gRybIHLcKcMEt1ZVwl5BGN/bDIhQd09QoLQnMXI
         VWsxNgXNwguGjHgmoy4bGA7pjzE7K4BxH9q+5EmwDG95V50hWuplcTrv0/tLzI5N0MdC
         WCHTFH8NuUjVwNELi5xiy23H7ScYxFt2ZCAS8D0V/Mtm7168TOBcKczYypxJ1STBbsgs
         3zlUrmGAmYvlrsM6wTDKEPIq8451UQaYnbjZ+AInvDqnJf/LfQ+094Q2a01l3cJi3OSa
         V8z5Of5G8UoEvprimgmIKYFhsWtdG/Y6xHMcCIlgh2powVRTVXv//HTFeiakXbN+tyyZ
         sBpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797984680; x=1798589480;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sGDdeql11lLsnh1Shzrt6iJRdGeNfOnWsgxUbeuM12c=;
        b=LUBputeEXG0uJUgUVeuUE84GvLyy7jIPmPFK4FWqFJR9GbOeyglv0CocMwLCXteaYQ
         9RSgJUYC/xiFRJy8No4BqPXnDk8ofa8i7z4F/B6um6bzYgGar1LlvMHm8EsFu1H2+gIl
         RoGdjCgZ7suhIurdX1DgAdOmcFXGAEKr1UJZ3Kz/5gYYh9iRMw12GR+z5D9t7LZzPuaH
         D4Ga1MsA4GY8GWCnq9EadvNVdZ314cXuBDhUoxeTzbptOXmyHcfuxnqsPtGHsC4DJb9J
         wVt3/QaFASr/DXSGKTd3jK8/X14mTOXKVIQ3fMCHedqiuRpOvEfiX5J/ZNoLbfr+I4e0
         nIQw==
X-Forwarded-Encrypted: i=1; AL+hErFoRE1C0pn6qt6CPsvQTc2NK7kZDDnW2JAU+pUaJ/5o6NXU3ypKPDdgFxZbQtekr3s53cX+pEsh8KVY+wZk@vger.kernel.org
X-Gm-Message-State: AB4q+uGfSNctjQXAy/aV91Ooab0sjW7g743UN3F3jZlG2L9tceqjjupB
	fkIJvpSlYCVo5C69+dr3PJQqkht9N0caeKChj1Q+KSVSpRUbRzHHzbdM
X-Gm-Gg: AZFdTZe1Kc1d/jcMPaVP/9HAxG/P82d4WHihpA+sBYaYHgsPXbGeC4s/QTGRlskLKnQ
	ay+iVeCMptpCBbhFuwjdK2Mvi/MXT9RI0ddMcbD5Z/OC5ay1tny7BJG93ZP3c4n47wFjv60HGHZ
	EsApdMbzApwPqPSSeANKuyMsRvWm/6RNnify6DHNUVYd1ZFM3J3kMECTvB8Unbb43w08Xy1SpTW
	ZWGQrFw0zhiYiMv13BUsb8nASVU+5GSofvwbCpY/HN6SJLSXnispdWA5Dgyl/Is5BEDA+H9frw1
	+0t4qNnfT2UEo+R391akLoh4uTCr+me69wQtkyh5/9kD02OD3mdILFu/uX4hFSTAS+4Tztizl8A
	w2igLxdbmT2oq3xaeBaRR51umUwRLzt/yqRqM9AMThyKsL2XKZrhLoAtT2J5O80oj6Kfi/3Ep3c
	P8e5S8ZYnEe5X4FqinH2vzMX2dLjnbtNowb7w9zCFezMCYau32HcXeLkRxVuTr+HhEOgTEiBCeE
	t/kpVI0kltlzkPAu3S/Iqhmytr6AY3SMUiiXB43uUGRdKo3Z6KG9Wrp1tDejX8cz3zJwYcfhS2N
	rsoh3A8yhg1kyImnGR3rU14/hqERjC9D296HdToxfeJWcBvFDW9FlK0v0cETlI77nYmtZvriImA
	=
X-Received: by 2002:a05:7300:5b83:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-38b278ae184mr5492050eec.4.1797984679502;
        Tue, 22 Dec 2026 16:11:19 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.220.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm36928930eec.20.2026.12.22.16.11.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:11:19 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Jan Harkes <jaharkes@cs.cmu.edu>,
	coda@cs.cmu.edu,
	Christian Brauner <brauner@kernel.org>
Cc: codalist@coda.cs.cmu.edu,
	linux-fsdevel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH] coda: copy upcall reply before unlinking request in coda_psdev_write()
Date: Wed, 23 Dec 2026 08:11:15 +0800
Message-ID: <20261223001115.1210702-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

coda_psdev_write() unlinks the matching request from vcp->vc_processing
under vc_mutex, drops vc_mutex, and only then copies the reply from user
space and sets CODA_REQ_WRITE.  Because copy_from_user() can sleep or
fault indefinitely, a signal delivered to the waiting process in
coda_waitfor_upcall() can observe the request with neither
CODA_REQ_WRITE nor CODA_REQ_ABORT set and unlink it a second time.
coda_upcall() then frees req, and its venus_*() caller frees the buffer
req->uc_data points to.  When the writer resumes, it writes into the
freed request and reply buffer.

Observed on v7.4-rc5+ (d14d00a5fea1) with CONFIG_DEBUG_LIST and KASAN
when interrupting a lookup while the reply write was paused on a page
fault:

  list_del corruption, ff110001094c7000->next is LIST_POISON1 (dead000000000100)
  WARNING: lib/list_debug.c:56 at __list_del_entry_valid_or_report+0x117/0x210
  Call Trace:
   coda_upcall+0xbce/0x1870
   venus_lookup+0x277/0x4b0
   coda_lookup+0x1aa/0x3f0

  BUG: KASAN: slab-use-after-free in coda_psdev_write+0x7cb/0x880
  Write of size 2 at addr ff110001094c701c by task venus_stub/408
  Call Trace:
   coda_psdev_write+0x7cb/0x880
   vfs_write+0x2a0/0x11d0
   ksys_write+0x12a/0x250

Look up the request under vc_mutex first to bound nbytes by
req->uc_outSize without unlinking it, copy the reply into a kernel
buffer with vmemdup_user() outside vc_mutex (matching the downcall path),
and then re-acquire vc_mutex to re-find, unlink, populate, and wake the
request atomically.  If the waiter already gave up and removed the
request while the copy was in flight, free the temporary buffer and
return -ESRCH.

On CODA_OPEN_BY_FD, a failed fget() used to return -EBADF after setting
CODA_REQ_WRITE but without waking the waiter.  Now that this runs under
vc_mutex, record EBADF in outp->oh.result, wake the waiter and drop
vc_mutex before returning -EBADF.

Compile-tested on v7.4-rc5+ (d14d00a5fea1) with KASAN and W=1 -Werror;
the fix itself was not runtime-tested.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/coda/psdev.c | 81 ++++++++++++++++++++++++++++++++++---------------
 1 file changed, 57 insertions(+), 24 deletions(-)

diff --git a/fs/coda/psdev.c b/fs/coda/psdev.c
index 3c3148588..7852cb914 100644
--- a/fs/coda/psdev.c
+++ b/fs/coda/psdev.c
@@ -88,14 +88,25 @@ static long coda_psdev_ioctl(struct file * filp, unsigned int cmd, unsigned long
  *	Receive a message written by Venus to the psdev
  */
  
-static ssize_t coda_psdev_write(struct file *file, const char __user *buf, 
+static struct upc_req *coda_find_processing_req(struct venus_comm *vcp,
+						u_int32_t unique)
+{
+	struct upc_req *req;
+
+	list_for_each_entry(req, &vcp->vc_processing, uc_chain) {
+		if (req->uc_unique == unique)
+			return req;
+	}
+	return NULL;
+}
+
+static ssize_t coda_psdev_write(struct file *file, const char __user *buf,
 				size_t nbytes, loff_t *off)
 {
-        struct venus_comm *vcp = (struct venus_comm *) file->private_data;
-        struct upc_req *req = NULL;
-        struct upc_req *tmp;
-	struct list_head *lh;
+	struct venus_comm *vcp = (struct venus_comm *)file->private_data;
+	struct upc_req *req;
 	struct coda_in_hdr hdr;
+	void *reply;
 	ssize_t retval = 0, count = 0;
 	int error;
 
@@ -143,39 +154,56 @@ static ssize_t coda_psdev_write(struct file *file, const char __user *buf,
 		goto out;
 	}
         
-	/* Look for the message on the processing queue. */
+	/*
+	 * Look up the request first so the user copy is bounded by
+	 * uc_outSize, without unlinking it yet: copying from user space may
+	 * sleep or fault, and a request left on vc_processing without
+	 * CODA_REQ_WRITE or CODA_REQ_ABORT is still owned by the waiter.
+	 */
 	mutex_lock(&vcp->vc_mutex);
-	list_for_each(lh, &vcp->vc_processing) {
-		tmp = list_entry(lh, struct upc_req , uc_chain);
-		if (tmp->uc_unique == hdr.unique) {
-			req = tmp;
-			list_del(&req->uc_chain);
-			break;
-		}
-	}
-	mutex_unlock(&vcp->vc_mutex);
-
+	req = coda_find_processing_req(vcp, hdr.unique);
 	if (!req) {
+		mutex_unlock(&vcp->vc_mutex);
 		pr_warn("%s: msg (%d, %d) not found\n",
 			__func__, hdr.opcode, hdr.unique);
 		retval = -ESRCH;
 		goto out;
 	}
-
-        /* move data into response buffer. */
 	if (req->uc_outSize < nbytes) {
 		pr_warn("%s: too much cnt: %d, cnt: %ld, opc: %d, uniq: %d.\n",
 			__func__, req->uc_outSize, (long)nbytes,
 			hdr.opcode, hdr.unique);
 		nbytes = req->uc_outSize; /* don't have more space! */
 	}
-        if (copy_from_user(req->uc_data, buf, nbytes)) {
+	mutex_unlock(&vcp->vc_mutex);
+
+	reply = vmemdup_user(buf, nbytes);
+
+	mutex_lock(&vcp->vc_mutex);
+	req = coda_find_processing_req(vcp, hdr.unique);
+	if (!req) {
+		mutex_unlock(&vcp->vc_mutex);
+		if (!IS_ERR(reply))
+			kvfree(reply);
+		pr_warn("%s: msg (%d, %d) not found\n",
+			__func__, hdr.opcode, hdr.unique);
+		retval = -ESRCH;
+		goto out;
+	}
+	list_del(&req->uc_chain);
+
+	if (IS_ERR(reply)) {
 		req->uc_flags |= CODA_REQ_ABORT;
 		wake_up(&req->uc_sleep);
-		retval = -EFAULT;
+		mutex_unlock(&vcp->vc_mutex);
+		retval = PTR_ERR(reply);
 		goto out;
 	}
 
+	if (req->uc_outSize < nbytes)
+		nbytes = req->uc_outSize;
+	memcpy(req->uc_data, reply, nbytes);
+
 	/* adjust outsize. is this useful ?? */
 	req->uc_outSize = nbytes;
 	req->uc_flags |= CODA_REQ_WRITE;
@@ -187,14 +215,19 @@ static ssize_t coda_psdev_write(struct file *file, const char __user *buf,
 			(struct coda_open_by_fd_out *)req->uc_data;
 		if (!outp->oh.result) {
 			outp->fh = fget(outp->fd);
-			if (!outp->fh)
-				return -EBADF;
+			if (!outp->fh) {
+				outp->oh.result = EBADF;
+				retval = -EBADF;
+				count = 0;
+			}
 		}
 	}
 
-        wake_up(&req->uc_sleep);
+	wake_up(&req->uc_sleep);
+	mutex_unlock(&vcp->vc_mutex);
+	kvfree(reply);
 out:
-        return(count ? count : retval);  
+	return count ? count : retval;
 }
 
 /*

base-commit: 01501348095533e86c662735e2b45e32950f77a6
-- 
2.49.0

