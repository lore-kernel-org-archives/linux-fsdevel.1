Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724494;
	b=d7XRw79OTyH5T0Z3DxcuOJmIJBCPTkgxQWQdGAwJMAhFhH3OIMVHx5OES2NdRT2kSwBw
	 22XLhz9jCCtr0YLXyqohGE9gR0kru7IYT6zoEq/ko09Swz0gD5rNt7Mm11TEJdpZOiD4b
	 maW12I0URcCuvbtNLCTdC+R5EBDw+fBX99PzIPPJpBvfoAigjr6VrgWM1021pU1vemUgT
	 m7xVrffmc+nSPqrJcIuzNBc/ZfiuKs0r2Q52pi4/vKf10doCiFC2PMaoexbCqCFbDeoWv
	 cHVo/j7Y6KCC3wbF6HAN3ROtNxlfkSVXfcNIQaraEQF385vqqw+3gGL1oN5t20vRqNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=g9aSzqNZpzaylmq94kdO4YRu4iieG+8aZBl3mXbMmxs=;
	b=JhL9xdAwHn0YwM6K5Q5VzME/QGvsCgoP5BGB39843mqUHBx2GXQOWZ8WmxI/Au2K519X
	 36UPw0DhyCKMnunsbWPmuF/fgZECanMpdHRaILsDmVIdwG1C22k+X7BKQIP6icnKQjJ4B
	 dRE9xO+zZ6y0JbxpPtlSIDD4pHdWKzZyylfYr5GECN094igAITE14URTQ3AKHFgQJe3dR
	 2FY8v8zcEziA2Q1rg30207PP5kNP1J33YFXild+T6Ty+9aj9r3AtCaUvdVvdau1j5bjCg
	 JYhKgfQ9eZxspLuYZJgJTxhBXijJA1z4rnj4d5EcBWQPnADhZyuX5d4IEUqFABO0sUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uUpigQxM;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03666606A335
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 10:08:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03666606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uUpigQxM
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso2365566f8f.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 08 Dec 2026 02:08:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796724491; x=1797329291; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g9aSzqNZpzaylmq94kdO4YRu4iieG+8aZBl3mXbMmxs=;
        b=uUpigQxMurp8mBqbs2mvZxx2cG9+BEINls6uhKRrWeScAgspL22YWh7sSe318jo8Dh
         AGve/3EIS4YqN+FPBSqk05iTpIIvPCpOcokJJug/xTL/GYPvT+qUi7cl3+NJ/PzwOVNq
         8HVLPrjpdsoigM1CS2h30t3U7ke373ZATMtDV2WOBhekPToG4PxGymLKei7wIlMjvIP3
         FV3u6v6NWZxxCwZCEd9GbHsOd88JdkhdL2i+T9wOkbSUAOr2UiW3qbKtnLlkKxHI9bFt
         D8ukKQ1AKSHB+xZ/Q3wH2C7xH4ybz8HcIBdWmzk0qkHK0H6Pw0ZqS2VRYHUAoLd4N9eZ
         BKAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724491; x=1797329291;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g9aSzqNZpzaylmq94kdO4YRu4iieG+8aZBl3mXbMmxs=;
        b=WqoPYWYDi4cNhtNfSWNhW7kM9dxVFN5YPUqNJKJRkXwZspv5Uup5NitqUKuxOHhCJ0
         4yMax//suwWgoeF/va76tXQBUNEfiNYj4rKw8CS3mE7bTh+oYTBTjenk/G0BpvxYLgp1
         D2GeCiBa2RswN8k4nLMZSII0JKI+KbUFI32CdSCXlIhfcygCe1aRb04csBVF4nnHa78Q
         viWlCXHGW6OLzwWrWudJxwRdXNA67EnrBRGcD+8XpiF+2cUXZjJ88/eTy1BQfP+fWSj+
         iso/XToNE3j4Xbb5kXc7Q9NoiU35Cl56HwPNxPTu1z0IZHRaM7VDnlPtvtjN1CAo7132
         zCoQ==
X-Forwarded-Encrypted: i=1; AL+hErFJt4mBAqDXO0NlesWGUkfBr4CjNrZGIpy8NM3PRoXO0i8R4BOCRBu7hBg/heqtvEVJg9SOdE3lB5QEBLdz@vger.kernel.org
X-Gm-Message-State: AB4q+uE3fH/Txticq6B53yjarWVG5MAo9fuVy7X0SyvdhwivB9NEIZOz
	LKlH6qqcXzgsRXoFlvUMNfRZdtFSHrSbLqcER7kojZ1fUBsgGZCMhpyv
X-Gm-Gg: AZFdTZfANo22BLy52zdvplUunkGpwInkpyxZu6Q64RxalkzbZuvd43flhMJyxwORC4b
	lm2xT6vt0R0o9TkXjExmYeVkQWygupx4iIjrhYmwiPSxLEArGPNwJ0ifKeA26wzySi1aXhuoYuX
	x69A2bvFE06g/+ulNGLKHx9fsQ8i88kVcw3vbrh0WEN9XfwX+4z38HYKLk0LuE3AYsD12Ab4W+Z
	Ez3qvYiQ0muu6VLHBjgYivrzAnT6fPK4tFCX/q6d6pU4zDC7fAPEJCX011fxJKtFzY2LsUFYBtr
	N9pXdQmsDXj2eSRHPU/XbmITvsQ6o69Im6yo+Z8kn/GbqMxB8TXB3Hu/Lapu3dPDNzifFcfB2KP
	XqAFH/GrzxlhjGHlS04Rzv3Pieqx94xzsYP7D+/0YB3bb1XXZUdNIbn0LYhyB0NINNZh+Pn+C5V
	mEaO32x7CHXkzGCade1qYFpAwiroeDyb0WvU1rWVwpfqjvKCaLxNHbz59nsIH1g4zL52oaCA84x
	K03b3tr1Xh14+/GvjnqqqE/I5/k52qPghHit7zOaj9MXK1T6iMSd6ss90Dlm4LQgvzDFgEH/5GB
	KugHRXD9bD2vBbmQjDfrJ8j4CEwlJKc9k/KB+Xtk17ZeNg24O2PtHqg7iekU87mfqZjh9yRuhv8
	o20IMtgR+tsQ=
X-Received: by 2002:a05:6000:491e:b0:4ac:a772:6485 with SMTP id ffacd0b85a97d-4d1eb0300fcmr27927669f8f.31.1796724491080;
        Tue, 08 Dec 2026 02:08:11 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dbf82ff3adsm9629980f8f.19.2026.12.08.02.08.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:08:10 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	linux-unionfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	=?UTF-8?q?J=C3=A9r=C3=A9my=20Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] ovl: compare lower idmaps by their mappings
Date: Tue,  8 Dec 2026 11:08:06 +0100
Message-ID: <20261208100808.1221072-2-amir73il@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208100808.1221072-1-amir73il@gmail.com>
References: <20261208100808.1221072-1-amir73il@gmail.com>
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With index=on or nfs_export=on, overlayfs fails the mount if two lower
layers on the same filesystem have different idmaps.  It compares the
idmap objects, but every mount_setattr(MOUNT_ATTR_IDMAP) call allocates
a new idmap object, even for the same user namespace.  Container
runtimes, such as podman with --userns=auto, idmap each lower layer
with its own mount_setattr() call, using the same user namespace, so
their mount now fails, although all the layers map the same ids.

Add mnt_idmap_equal(), which compares the uid and gid mappings of two
idmaps, and use it to compare the lower idmaps.

Fixes: 720f40c05b27 ("ovl: reject different lower idmaps on the same fs")
Closes: https://github.com/podman-container-tools/podman/issues/30442
Cc: Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Cc: stable@vger.kernel.org
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
---
 fs/mnt_idmapping.c            | 37 +++++++++++++++++++++++++++++++++++
 fs/overlayfs/super.c          |  2 +-
 include/linux/mnt_idmapping.h |  1 +
 3 files changed, 39 insertions(+), 1 deletion(-)

diff --git a/fs/mnt_idmapping.c b/fs/mnt_idmapping.c
index bed57094cef00..70c3ff74933f7 100644
--- a/fs/mnt_idmapping.c
+++ b/fs/mnt_idmapping.c
@@ -340,6 +340,43 @@ void mnt_idmap_put(const struct mnt_idmap *idmap)
 }
 EXPORT_SYMBOL_GPL(mnt_idmap_put);
 
+static bool uid_gid_map_equal(const struct uid_gid_map *a,
+			      const struct uid_gid_map *b)
+{
+	u32 nr_extents = a->nr_extents;
+
+	if (nr_extents != b->nr_extents)
+		return false;
+	if (nr_extents <= UID_GID_MAP_MAX_BASE_EXTENTS)
+		return !memcmp(a->extent, b->extent,
+			       nr_extents * sizeof(a->extent[0]));
+	return !memcmp(a->forward, b->forward,
+		       nr_extents * sizeof(a->forward[0]));
+}
+
+/**
+ * mnt_idmap_equal - check whether two idmappings map the same ids
+ * @a: the first idmapping
+ * @b: the second idmapping
+ *
+ * Each idmapped mount created by mount_setattr() gets its own copy of the
+ * idmapping, so two mounts idmapped with the same user namespace have
+ * different idmapping objects.  Compare the mappings themselves.
+ *
+ * Return: true if @a and @b map the same ids, false otherwise.
+ */
+bool mnt_idmap_equal(const struct mnt_idmap *a, const struct mnt_idmap *b)
+{
+	if (a == b)
+		return true;
+	/* The nop and invalid idmappings have empty maps */
+	if (!is_valid_mnt_idmap(a) || !is_valid_mnt_idmap(b))
+		return false;
+	return uid_gid_map_equal(&a->uid_map, &b->uid_map) &&
+	       uid_gid_map_equal(&a->gid_map, &b->gid_map);
+}
+EXPORT_SYMBOL_GPL(mnt_idmap_equal);
+
 int statmount_mnt_idmap(const struct mnt_idmap *idmap, struct seq_file *seq, bool uid_map)
 {
 	const struct uid_gid_map *map;
diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
index e61aab1999d36..36a9d7e1372b9 100644
--- a/fs/overlayfs/super.c
+++ b/fs/overlayfs/super.c
@@ -1157,7 +1157,7 @@ static int ovl_get_layers(struct super_block *sb, struct ovl_fs *ofs,
 
 			if (!fs->lower_idmap) {
 				fs->lower_idmap = idmap;
-			} else if (fs->lower_idmap != idmap) {
+			} else if (!mnt_idmap_equal(fs->lower_idmap, idmap)) {
 				pr_err("lower layer '%pd2' conflicts with idmap of another lower layer on the same fs, mount with '-o index=off,nfs_export=off' to override.\n",
 				       l->path.dentry);
 				iput(trap);
diff --git a/include/linux/mnt_idmapping.h b/include/linux/mnt_idmapping.h
index 78eeef4c29965..79f159ae20e34 100644
--- a/include/linux/mnt_idmapping.h
+++ b/include/linux/mnt_idmapping.h
@@ -123,6 +123,7 @@ int vfsgid_in_group_p(vfsgid_t vfsgid);
 
 const struct mnt_idmap *mnt_idmap_get(const struct mnt_idmap *idmap);
 void mnt_idmap_put(const struct mnt_idmap *idmap);
+bool mnt_idmap_equal(const struct mnt_idmap *a, const struct mnt_idmap *b);
 
 vfsuid_t make_vfsuid(const struct mnt_idmap *idmap,
 		     struct user_namespace *fs_userns, kuid_t kuid);
-- 
2.56.1

