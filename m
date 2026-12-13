Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143362;
	b=uggj64AmeGpkDgSNyJHSIUBP80a91Ihx35pHn9o7vDRJZm6ONxvsltGiTj8+xDAhntJY
	 H+kS9K+/aU4UWuFgf2V+/LJR+IXRM+0evXx+3ph6AjdlE/7MFVJ3rx9zEHDB+9DQN0FGs
	 7YACVEhig8jLq40PGncC8s70ugnmiqR7u/AzCZV7zywGLLIzo0KdhTuzZqaW95uL6xb4k
	 N7oaaAUVJxVuAmQjm/PMx/2aBNG+0VuIzq4dVs9nCTZIwadoMxivSpvx4bCs4SRRYDqxx
	 v5U1V5gHqbRzY6gc1awB/MX/Ypc+UsDz5e2GJxpBvYATfapwXOVjcGTv3R72B6Vqh7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6dK0JusrdSC9E16bjwWsK+h+H/YkEPmDStUD3MvOOyo=;
	b=1guQKpe2bwfuf2N4ecfWjj9w4CCGToLy6nhc8EcoTVDdEHY3Hr+xleNwLv2BawWkX/fO
	 Bn1ZjecuofJlW2uhay9z2cbENIqpTn0L+d23WjR2q2NbabnazvlsCyFB7VsPJliwKixqJ
	 2xipuIZ16vToLJzPZPO28KwfNFRDCvBxeo9jPZXoj23Iic0ScaSmiMPBinhRvTeQEMo1w
	 Lsl9ubidUJuGeKPtWQs8XPuX922XltajBSbK5aZ0kBrxBufzQ6lrrUanqt7913dPRFs+E
	 LD9mFdVT0I7NcP72usgt7qZnMDHGDWj+S1VhHlNNwZPWM0qV6rzq86cdPPHu/sPjgzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zmh7qZsQ;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F05B606A32F
	for <linux-fsdevel@vger.kernel.org>; Sun, 13 Dec 2026 06:29:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F05B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zmh7qZsQ
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71bb0f27587so1550100eaf.0
        for <linux-fsdevel@vger.kernel.org>; Sat, 12 Dec 2026 22:29:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797143361; x=1797748161; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6dK0JusrdSC9E16bjwWsK+h+H/YkEPmDStUD3MvOOyo=;
        b=zmh7qZsQrfV9l+j7wA7CD5yUqfnnnMDrpKok/SGrIjFfESZJq3oGP+t/kHsxXVSc6T
         0J8vS4J7DOTf/7lPeDb8UEsKtLLdEastVwL64HQ+uuertDKqrSRVzA7HJYn2rUMyZA61
         iyuXG3LT+p5bFCk2MDPjIcRPmo+nA4dbpznH50ZH7JmBTz6Vkbp5LDJulhWyy6afPwgI
         5zWqiEkm4FjK5G9PtMG/15jg/nZIG7kpMWlXsiWgOcBb/T0XC2TI+gIJtkJ5avUQFRKe
         rLP1QHPeHnvIKQ7HMk43zx5MA3nFxTfV9+YVDfKt6S4Dj7qpc8oe0neGEW1rGJuiIppX
         wevA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143361; x=1797748161;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6dK0JusrdSC9E16bjwWsK+h+H/YkEPmDStUD3MvOOyo=;
        b=AUWQnqEvdym2VNquMYE9zqH2xyo/OONqJYOgk56csfAuRl0a2kJjdeQEY1tcacXrJx
         Y+NceufXlcYF+RD1IWTMMtzWWNRhvQGxcTYfZBuLaXxHSckXaDYeCQh+oIUpc7gEOuxf
         Ayde0QQOESYjKthp05k65ocgTj0WbHZZo8HPuAhUFssuQEOtrfJI/kf/+/94tGD6Dljd
         1syHf/yVTFzaoDA452pWPwtmTpQEnLPbtm6FREOsK+A0Cnn9oxaC0IGupavbNSu0OPGJ
         RskSep67FiXK+ppSAiU81DdUFKMBPpqk1WJ/TrqK2aZNcpN1Csz9b5Rd7IvoEIzSQVYj
         vRgQ==
X-Forwarded-Encrypted: i=1; AL+hErG4DFL2EOb4b07w49A2XbGAVoQ9Ukymq/tdj8GAVKS/qad+wUfgD6Q5Hync2xqugam9tR+29UD8KmBJoCbu@vger.kernel.org
X-Gm-Message-State: APuU4Z98eJrx76+rfRiFL//iyNUQ2ElVMj+dza6SpsxXeeKMZ//Rk3Ym
	7bZv+dJT7cPHCbjFZcsuxvZ9wIIYeOVx8nTKYcGq7Ywp/lIW7SvOblWW
X-Gm-Gg: AZFdTZe9dFj3EIqha2tIlhz4a0TgnAUGOvmuDeDmFHr6kZ52AeMHlYbRESGHFW/j2sD
	rNQoc92Ai9OCyR0/bJ02L82j6xoSsGCRVqx5RSwaJughG+b3mV8zPYbMlhHJGlEfG6xHV9aRYtb
	rm7nk1iFUh58Zo8nDX5TTkMCFCYpA+W+WG/prUtdRKvrPB96X09kJEseyyK1mQJNNNN/RBQ3amX
	RSsC7zpIPFuOJ5q//tzw/dKuN6QuYjKTcnpVrNu9t9riLiS6foBbIGNhpDaKhY4wCr51D/s8Wje
	+kGEthbUjpEZk+pfW96QDgTBdnQPtfi9EFJzX8sUon5zZofmLisnGLE8rRWrIYhzh5Ytc3zUm5P
	EffdrnVgfycUd6g4pqMV4eUBwUGnR6h/IjBISzCGJDCoHDhu57M49/Wta0ypEw3f51QEtKCh7l7
	YQvkwlDawtT8MckghyZwkCIL8PVR3vnSd4/P2C8t/V2m8CWMXe35Gc0O98FODnHptdLhHN/Bd+z
	614rcGGaJeJOBOxM6eHWOa8256emPJf0QBPBAM2CvVVM8WRjBlR5vMz0yPmZkCTqMqQBKc3AFSl
	2eZ7N0duXV4S6xVLVjB0jTBtb4c/V1ZCN31tDviysxcridLm0paJCf6vCpP8sdDV7zvzWsUROjA
	QI4AhogC17zNiZXriqL8d90JeKCYRs5QjMe1qVaSmMG5b+qJKM0qRUqFfiX4IWOXQPdSs+Iaul1
	ck5fcePP8zTzDt
X-Received: by 2002:a05:6820:4def:b0:71b:416d:eb26 with SMTP id 006d021491bc7-71c6236241amr2868902eaf.24.1797143360934;
        Sat, 12 Dec 2026 22:29:20 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3943337eaf.3.2026.12.12.22.29.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:29:20 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: German Maglione <gmaglione@redhat.com>,
	Vivek Goyal <vgoyal@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	virtualization@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	fuse-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] virtiofs: flush the done works again after resetting the device
Date: Sun, 13 Dec 2026 06:29:02 +0000
Message-ID: <20261213062917.1520799-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

virtio_fs_remove() flushes each queue's done_work while draining, and
only then resets the device.  A broken or malicious device can interrupt
in between, so done_work is queued again and can run after the
virtqueues, and with nothing mounted fs itself, have been freed.

Flush the done works again after virtio_reset_device(), before the
virtqueues are deleted.

Fixes: a62a8ef9d97d ("virtio-fs: add virtiofs filesystem")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped me write and run this reproduction test.

Tested on 09a36f3815fa (v7.4-rc6) with KASAN, in a QEMU/KVM guest with
vhost-user-fs-pci. Test-only parts: a fake vhost-user backend that answers
every kick with a used entry for a buffer it never got; a hook that kicks
the hiprio queue just before virtio_reset_device() and waits until the
callback has queued done_work; and an RT task on the CPU that takes the
interrupt, so the kworker runs only after the remove is done. Unbinding
the device (nothing mounted) without this patch (3/3):

  BUG: KASAN: slab-use-after-free in __queue_work+0x12e8/0x1580
  Freed by task 1:
   kfree+0x129/0x3c0
   virtio_fs_ktype_release+0x74/0xa0
   kobject_put+0x101/0x1e0
   virtio_fs_remove+0x395/0x5c0
  Last potentially related work creation:
   queue_work_on+0x6e/0x80
   vring_interrupt+0x204/0x560

followed by more reports from virtio_fs_hiprio_done_work. With it, the
work runs before the virtqueues are deleted and nothing is reported (3/3).
I did not test the mounted case.

 fs/fuse/virtio_fs.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/fuse/virtio_fs.c b/fs/fuse/virtio_fs.c
index 6ddb2f181a16..e28aa6defb7c 100644
--- a/fs/fuse/virtio_fs.c
+++ b/fs/fuse/virtio_fs.c
@@ -1242,6 +1242,7 @@ static void virtio_fs_stop_all_queues(struct virtio_fs *fs)
 static void virtio_fs_remove(struct virtio_device *vdev)
 {
 	struct virtio_fs *fs = vdev->priv;
+	int i;
 
 	mutex_lock(&virtio_fs_mutex);
 	/* This device is going away. No one should get new reference */
@@ -1253,6 +1254,9 @@ static void virtio_fs_remove(struct virtio_device *vdev)
 	virtio_fs_stop_all_queues(fs);
 	virtio_fs_drain_all_queues_locked(fs);
 	virtio_reset_device(vdev);
+	/* Callbacks before the reset may have queued done_work again */
+	for (i = 0; i < fs->nvqs; i++)
+		flush_work(&fs->vqs[i].done_work);
 	virtio_fs_cleanup_vqs(vdev);
 
 	vdev->priv = NULL;

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
-- 
2.56.1

