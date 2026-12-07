Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654262;
	b=qW9IZugDj+553kv+VoRvwBl6y7qcy/ms5c3LdZ8fxYhGwRQzas+f6wbtKUZOLP5O9KTb
	 twQLxmqMEO27TjjCgdFDrplqT7EYJlgCF6mDrTclXukwc9HDTef89F+EWNaKNYHhPVtxJ
	 BURYmUQfM1S82RCtHA2dFCFdU5guJzZM+hngHBHtWs0TegGvVAgGZVXmPL2+6nHcfkE52
	 Lj7uVYU14VZ6W2YZKCy6vTJa2ggX7/HpnrX5CULOBReWh24TYke2tsUj8TdJS+ki4lkyO
	 bHulEIz168bHXIHuaZWmXi1d1aGeczbUfikxaDaL+pfqi/sReyebtuK9X2PKlFPI1CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654262;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=omkqa3AveFKuNHa1yF5xTdUwnyPIdI8fXRB0yPE8G70=;
	b=BSugICtGZlLufNoNthIZlklwfiOhJEby+chlQM7LmIsWjzv+BPRnislujeVTDFJd0W+w
	 gJ5SQZr5NpU9INuJe1+9H8c/hF02L0tKvc6HNtxTHTdjvljrpXTBTc49MrhOXj++eSx30
	 yhdui4AAZ958AAhQjCX+MGU0Nlh9HmDJEttod6SwC59E+EXn6fMq1+YDZ0DTCo68b2tb2
	 R6OLHCrTq4ICOx5+OKEyzbAIYOdajOko+l5xuGXaEDb8jdNEPI+IyEpjBJQk/5PP74CNB
	 gu8DAcwCqdj+dSkob0FtbWpzPjyqa+TwLv1lqO9PYlpGtlpmygJhU4KudBH1K7zzF+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKEO2hmg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58887606A324;
	Mon,  7 Dec 2026 14:37:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKEO2hmg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BCFB1F00A11;
	Mon,  7 Dec 2026 14:37:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654262;
	bh=omkqa3AveFKuNHa1yF5xTdUwnyPIdI8fXRB0yPE8G70=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=fKEO2hmgAEkKOH3oXoIiXaq+QjInzyqdDXSjMN83LkTqykxzeXO+S8DedbB2gxLNq
	 QDZ+AbkUbB9mrn/EbM4pwXdN9H1+30QLhZENs96ZLZy+iFXW3ZQOIZ4t3S30kRTFx8
	 y1b55vOVfLmRTuyTAIL6MgZA3q1mkyOMP2Lqz5+FZi/XNJOwRgvaUoiuY9DnOCtGMn
	 X73AVJyo3jMB/yvn7uzOHImnvgDsB60cMurbUMrXrJUuDFNczzXD6Xfyk8cVzY64pw
	 9c3y2JLP27cN0XN5u3s1FlP9xhJgRDLXG2YQGx5tDyhiboEmtWfVf9MF4c1fih8bgb
	 ZrrbgL829AC9w==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 15:36:57 +0100
Subject: [PATCH RFC v5 4/9] ucount: add charge_ucounts() and
 uncharge_ucounts()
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-work-pidfs-inode-owner-v5-4-0ed934e3fd23@kernel.org>
References: <20261207-work-pidfs-inode-owner-v5-0-0ed934e3fd23@kernel.org>
In-Reply-To: <20261207-work-pidfs-inode-owner-v5-0-0ed934e3fd23@kernel.org>
To: linux-fsdevel@vger.kernel.org, Jann Horn <jannh@google.com>
Cc: Alexander Mikhalitsyn <alexander@mihalicyn.com>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 linux-kernel@vger.kernel.org, Lennart Poettering <lennart@poettering.net>, 
 Christian Brauner <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=3708; i=brauner@kernel.org;
 h=from:subject:message-id; bh=UqFSBallqshlXbRRmVeoT+ZWDjyUUoT/PAUwwF3y1JQ=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFsSdMElDyEBoMfNdmemXYEtD5JQGqgOsifCUF
 AEaBRl2FlyJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxbEnQAKCRCOsFbVPuyx
 LVtGD/9DFDdvMYXRGc8ENglok1e7J77u9B0caCToL75mKiLuDJ3NgwP+MOzZWp5K1h+WGg2B1Ay
 tB8f38OdtSyLOpV6lfm3e7IGZHl2S3fwRORdkjqYh4zTf0A0GeJYoe/gv5bJOTq04KUlNKuUWE6
 oDHpsFVc7YFWE7jaTS1Ag1IFm52yYYp4c+ARENe7HVjbZWUecVXeAxMiqZaE359k8iSK9b6QTD6
 wvAoZ8mVd6/ctnNj63FjtFViK0PMn60MvPCX/jTdCMrzJhLpqCiWW9JHy6Hxi4NmJKbpywclN83
 wd2RdHWwCNkFLVLoXQ+GfbUz1k9jIxJ0oKU8brmC0/B6YiB0Fw1EqrTwDmwFskemSXYqko0/t34
 /3wT92LMzunewOZrHTIBKtaP7rrV9mzU/oRdQciWiq/iNWymmV3cUxzGT/O6XZCWCEuUqbit0d2
 J+ct+yj/lMFhZ33yz1V1GcpzYkanujDo/tO2BkXv6+ioZcYMhwsb55dZz8zo0ybBQKcn4/fYDgS
 XlKJ6PpAyI/7XIxsF2nGXEFTT4tGBVeGZT84uFZr2UsmoRfJXtT4I+uoKzjNd7UJ1bJ/q3Q7RiV
 c5CpEAkqUhxtD9lhrNSosOQGdscwS8PZBLl7oxw4EDDqnGmk89hDOQ18FjmkhbTa921hgQXfKWw
 ETNGTs2f7X93v2A==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

The per user per user namespace counters can only be changed by one via
inc_ucount() and dec_ucount() as they are meant for counting objects
such as namespaces or inotify watches. Add charge_ucounts() and
uncharge_ucounts() so callers can charge an arbitrary amount against
these limits. This will be used to bound the memory that a user can pin
with extended attributes.

Like inc_rlimit_ucounts() the new helpers don't take or drop a reference
to the ucounts. The caller has to hold one for as long as the charge
exists.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 include/linux/user_namespace.h |  2 ++
 kernel/ucount.c                | 61 ++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 63 insertions(+)

diff --git a/include/linux/user_namespace.h b/include/linux/user_namespace.h
index 91232053775d..72b891ab28bd 100644
--- a/include/linux/user_namespace.h
+++ b/include/linux/user_namespace.h
@@ -136,6 +136,8 @@ bool setup_userns_sysctls(struct user_namespace *ns);
 void retire_userns_sysctls(struct user_namespace *ns);
 struct ucounts *inc_ucount(struct user_namespace *ns, kuid_t uid, enum ucount_type type);
 void dec_ucount(struct ucounts *ucounts, enum ucount_type type);
+bool charge_ucounts(struct ucounts *ucounts, enum ucount_type type, long v);
+void uncharge_ucounts(struct ucounts *ucounts, enum ucount_type type, long v);
 struct ucounts *alloc_ucounts(struct user_namespace *ns, kuid_t uid);
 void put_ucounts(struct ucounts *ucounts);
 
diff --git a/kernel/ucount.c b/kernel/ucount.c
index 94b70502dc9d..517142e5b9bf 100644
--- a/kernel/ucount.c
+++ b/kernel/ucount.c
@@ -250,6 +250,67 @@ void dec_ucount(struct ucounts *ucounts, enum ucount_type type)
 }
 EXPORT_SYMBOL_FOR_MODULES(dec_ucount, "binfmt_misc");
 
+static inline bool atomic_long_add_below(atomic_long_t *v, long a, long u)
+{
+	long c = atomic_long_read(v);
+
+	do {
+		if (unlikely(c > u - a))
+			return false;
+	} while (!atomic_long_try_cmpxchg(v, &c, c + a));
+
+	return true;
+}
+
+/**
+ * charge_ucounts - charge an amount against the ucount limits
+ * @ucounts: the ucounts to charge
+ * @type: the ucount to charge
+ * @v: the amount to charge
+ *
+ * Charge @v to @ucounts and to the ucounts of all users that created the
+ * user namespaces @ucounts is nested in. Unlike inc_ucount() this doesn't
+ * take a reference to @ucounts. The caller must hold one for as long as
+ * the charge exists.
+ *
+ * Return: true if @v could be charged without exceeding any limit, false
+ * if not. In the latter case nothing has been charged.
+ */
+bool charge_ucounts(struct ucounts *ucounts, enum ucount_type type, long v)
+{
+	struct ucounts *iter, *bad;
+
+	for (iter = ucounts; iter; iter = iter->ns->ucounts) {
+		long max = READ_ONCE(iter->ns->ucount_max[type]);
+
+		if (!atomic_long_add_below(&iter->ucount[type], v, max))
+			goto fail;
+	}
+	return true;
+fail:
+	bad = iter;
+	for (iter = ucounts; iter != bad; iter = iter->ns->ucounts)
+		atomic_long_sub(v, &iter->ucount[type]);
+	return false;
+}
+
+/**
+ * uncharge_ucounts - undo a charge_ucounts()
+ * @ucounts: the ucounts that were charged
+ * @type: the ucount that was charged
+ * @v: the amount that was charged
+ */
+void uncharge_ucounts(struct ucounts *ucounts, enum ucount_type type, long v)
+{
+	struct ucounts *iter;
+
+	for (iter = ucounts; iter; iter = iter->ns->ucounts) {
+		long dec = atomic_long_sub_return(v, &iter->ucount[type]);
+
+		WARN_ON_ONCE(dec < 0);
+	}
+}
+
 long inc_rlimit_ucounts(struct ucounts *ucounts, enum rlimit_type type, long v)
 {
 	struct ucounts *iter;

-- 
2.53.0

