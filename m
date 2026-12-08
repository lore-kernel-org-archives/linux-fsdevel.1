Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724494;
	b=mxPHQGhNALyoTtz2HgkVH/8naKX9JdREvp/LYE7iILO4u5XBkGdDsQn3nsb7kpDE+gCG
	 0nTIDftjimEUb3LIERJN96GD1gJ0Fp4Tapw/2b5OH3rAxAgm1IyImD7deUw18HzU1SpIN
	 i8v922YB2Z/5vo5D3uLsKwHpX58ZPZjCb5Y9q8y1aiRo1kmzJQRCEH6YRdDG1zvjgKcTc
	 ZfZlgwlqJlv/mN7papIzy4uzK0ss0WNaMmRwfffBqfdAMrv/IIJqgx/AXw4XeFNySL9Yi
	 dXlUvsG85aWaNnrAv79Cv4/OzT5+CggoG/C7eS69hEbGqbKvBmXptLK8ZucPuD+snaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=j7ngcJwzpleg6b0ysPbHJbq6hWlrRZYAIRZfki6NJEQ=;
	b=TAUYS8zZs9f9MtKl3cbZRAAa+tW9e3a2aHLNInJuFIi7s1fI/M4oLStaTPyEBU0eyOmt
	 39+VH6oQXYtjucORe3HtjscaHK2UAR+FQbOHbTSYiVSIETXzRPA3s1pGTwLflguCLxZGG
	 FkdDve4v5TWdU0y1VUwWDVXnTBBsMEEsGT4IONNUSbOqx2Jljrijmr+Vz7JpF4w3K4PnX
	 fq6x7gAozl/peR9wpvI3GQLlEe246C7o5t8gs9AuDDh3Lr9KATDejlPv+saurV0qbdoKO
	 PDfDTzETmnIbIwTEN9nw5HtpV7TE6iua5TcnLRLjP6YN2oJcA0SYRvnL8D8YdtSirGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ttCCuCx9;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AF5E606A334
	for <linux-fsdevel@vger.kernel.org>; Tue,  8 Dec 2026 10:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AF5E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ttCCuCx9
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so35483545e9.2
        for <linux-fsdevel@vger.kernel.org>; Tue, 08 Dec 2026 02:08:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796724492; x=1797329292; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j7ngcJwzpleg6b0ysPbHJbq6hWlrRZYAIRZfki6NJEQ=;
        b=ttCCuCx9EYB4Yv5oL4vLd/pq0ciPj3vWhIZ9dgZpe0girSBTYc72xiTDw7tAzNL/Ra
         g9/7+mWrtkZPATaIo3dV9gY+oXOBNPtbZdfC6eL3LD+ZqBue345a6TaRJFC8YO4/tB/l
         iLAXLLmiI3inKR3DKz1n4HWyVDneRTdiy0v98dltW38LN1BEws5x7oCGtqqerHur+Qws
         echPjGnOv+kPrP3Us4L6NqI+qXwUJGYwYx/x5xSAuYAmigMsgcRjdmQlofF+LNMLm5d7
         tsIKFKoTIISkUTop66p6ubfVwrVBoVikjcMrwiuYd0hi0FUJtox8qfMlSlgbvZUp5KUl
         Sj9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724492; x=1797329292;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j7ngcJwzpleg6b0ysPbHJbq6hWlrRZYAIRZfki6NJEQ=;
        b=gtVj86Hia8KGtUc/Mvg0/jZHV/GFcexR4MNJv/A3JhwL6LztAqUTrFR9AeUBAzfNN3
         4Qtk+0l+JMUWPcZTwKjC2yMN4lPQdYkRb2NeP7MRrBa/+ybTaJ7lmDOjSJzqQpvpO8oS
         Kcff5j9xZfJfEdTTKiV7n0GJJjIfIo/eBuTYzeOgtUUm7rdp2MWkUpP7iBrLClERCngB
         t7Dbuj1g92QThtMaKpsFWsWv/baGSISraxfLO0sf8QIw53rmyLq3050XPdH21HVgXTPu
         Pfj5d0AsuEpC81sLCy4kapwfOnw1v1tn8n2cvpvijumNMg9oXmHE5hFE6eFIswtFdwAF
         JqMA==
X-Forwarded-Encrypted: i=1; AL+hErGubvn4VHV3nkLDMB+4cGZFJQSo2fPx/gdNB3i9y58qHrmwJA6OiDv/PKdxlG9qK2ISzzRZsdbHQz52CPn4@vger.kernel.org
X-Gm-Message-State: APuU4Z9HsBSdVPMYF5allpbirMf9qcUu5RMj7foMk7EEn4n6CqDuV0Cx
	03eUso9MEinn/04cT2kpUmZYcAVf3oaiMSs5b54gc0yAscfBB0+kODHG68fhYHTf9uE=
X-Gm-Gg: AZFdTZc1HyxcCAPBp6bMwJ2iVqno7Ud5edH/rQU+z6236mBSI2yws/JDimvVnnsbyjx
	cx8Hukq7UZHmgeW7JVIyfQc82w6dEJ3/OuvmibVoN2ehLQlfdfd2ZPbHJQspCG78A5ONFLXQrJ/
	COy5MqosvsRiCn+iXUHBdaeZxjbyHoy5f0sVQD+J4NoWJnZK9RvbYmxE++8wsD43w9p0gRV9RHN
	J9gb2KRzbMDzkZs3GmNjeGJfQqQsLFNUHdubyyXq9urIajTDToUZciRaC9P0qtnSKMuD6Q6uf7b
	ODyn0wifvIrgI0jjG9B1D3cqHaYFNOh424e9aYOEDscolH/05M5TxpmE0jtZy1GT/Kv+D8MfC4B
	vi3u65hamV6XCD07w8fYr2oYfWijZRJ3VWUpb0LTZzGI05+5SEuBOp0X8ZHq9nA/q5rU7ep/hzH
	vzJ/KIwqN6jUZAlzJzir4I9P/iivblstJUq3z6eFpiX4f3gnN9ZdouDDmsPATNIcdRmK5Bxr6bB
	jH8xgJU9qcZXdqeK1LPc/cI8W22iY4X8W6b8ynRPlIbKbOvGVFxbyQlge7SF+A9qSa2HMaKrOWJ
	aNPjjqyjzRwb4KPrZGZGoKifD4F5DHj6iWiLl0OopBQ5j+CX5PLegtUgS5IkYV2bzRPGlcjCSKJ
	yzO0R0tfOkg6M9dDMb0CbheRUWdQdZKte
X-Received: by 2002:a05:600c:1d15:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bbeb8dd644mr283882205e9.22.1796724492445;
        Tue, 08 Dec 2026 02:08:12 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c03ab9sm74392895e9.2.2026.12.08.02.08.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:08:11 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	linux-unionfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	=?UTF-8?q?J=C3=A9r=C3=A9my=20Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>
Subject: [PATCH 2/2] selftests: overlayfs: accept equal lower idmaps on same fs
Date: Tue,  8 Dec 2026 11:08:07 +0100
Message-ID: <20261208100808.1221072-3-amir73il@gmail.com>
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

Two lower layers on the same filesystem, which were idmapped by separate
mount_setattr() calls with the same user namespace, have equal idmaps.
Verify that overlayfs accepts them with index=on, as container runtimes
like podman with --userns=auto set up their layers this way.

Cc: Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
---
 .../filesystems/overlayfs/idmapped_mounts.c   | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c b/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c
index 5df42cf3e6883..bff3bc47451d0 100644
--- a/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c
+++ b/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c
@@ -543,4 +543,52 @@ TEST_F(idmapped_overlay, reject_same_sb_mixed_idmaps)
 	EXPECT_EQ(close(fsfd), 0);
 }
 
+/*
+ * With index=on, same-superblock lower layers may use idmaps with the same
+ * mapping, even if each layer was idmapped by its own mount_setattr() call.
+ */
+TEST_F(idmapped_overlay, same_sb_equal_idmaps)
+{
+	char lower1[PATH_MAX], lower2[PATH_MAX];
+	char upper[PATH_MAX], work[PATH_MAX];
+	int fd_lower1, fd_lower2, fsfd, mfd;
+
+	if (!ovl_supported())
+		SKIP(return, "overlayfs not supported");
+
+	snprintf(lower1, sizeof(lower1), "%s/l", self->base);
+	snprintf(lower2, sizeof(lower2), "%s/l2", self->base);
+	snprintf(upper, sizeof(upper), "%s/u", self->base);
+	snprintf(work, sizeof(work), "%s/w", self->base);
+	ASSERT_EQ(mkdir(lower2, 0755), 0);
+	ASSERT_EQ(chown(lower2, ID_HOST, ID_HOST), 0);
+
+	fd_lower1 = idmapped_layer_fd(lower1, ID_HOST, ID_NS, ID_RANGE);
+	ASSERT_GE(fd_lower1, 0);
+	fd_lower2 = idmapped_layer_fd(lower2, ID_HOST, ID_NS, ID_RANGE);
+	ASSERT_GE(fd_lower2, 0);
+	fsfd = sys_fsopen("overlay", 0);
+	ASSERT_GE(fsfd, 0);
+	ASSERT_EQ(sys_fsconfig(fsfd, FSCONFIG_SET_STRING,
+			       "source", "test", 0), 0);
+	ASSERT_EQ(sys_fsconfig(fsfd, FSCONFIG_SET_STRING,
+			       "upperdir", upper, 0), 0);
+	ASSERT_EQ(sys_fsconfig(fsfd, FSCONFIG_SET_STRING,
+			       "workdir", work, 0), 0);
+	ASSERT_EQ(sys_fsconfig(fsfd, FSCONFIG_SET_STRING,
+			       "index", "on", 0), 0);
+	ASSERT_EQ(sys_fsconfig(fsfd, FSCONFIG_SET_FD,
+			       "lowerdir+", NULL, fd_lower1), 0);
+	ASSERT_EQ(sys_fsconfig(fsfd, FSCONFIG_SET_FD,
+			       "lowerdir+", NULL, fd_lower2), 0);
+
+	ASSERT_EQ(sys_fsconfig(fsfd, FSCONFIG_CMD_CREATE, NULL, NULL, 0), 0);
+	mfd = sys_fsmount(fsfd, FSMOUNT_CLOEXEC, 0);
+	ASSERT_GE(mfd, 0);
+	EXPECT_EQ(close(mfd), 0);
+	EXPECT_EQ(close(fd_lower1), 0);
+	EXPECT_EQ(close(fd_lower2), 0);
+	EXPECT_EQ(close(fsfd), 0);
+}
+
 TEST_HARNESS_MAIN
-- 
2.56.1

