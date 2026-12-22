Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957764;
	b=liSA32hD07tqOLDbJc1B6Grvq7Qv7apgSu1zEM+qdlOMa9oYaJq+o+k6HEPu/6UUHpuY
	 9hdjeSiTaJHYCcybkhOgPO/Xou/IoNU5uDynXySPihLeOfuKj50pYK2RceOKibkZGEj9W
	 cOWEt5EsC6ajLUvO4MuH3HIY7m0UsqFBl0G/EuYVJuUavVtqureZAcT1bpO/G30z7R8s9
	 swdn5vTsrpsUma1NSfE9qRk6vyvgguyBTN/Odh3VQNFKaHdctDpG5vBi3AsYXzl/GRJw1
	 Nbst2kjbRPMtJsi4u7Qk9w2SAqzMbS5CT3fVUmdbd5X/nXEYOcdW78IF3q86UzI5TDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957764;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:To:Cc:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/+NTGB0kcuy38dbnQ9cvZI/i4jEZew4uM+BlpXBu0cg=;
	b=wFW/eZe/30NlVE15bWThkA9eiYJ8DLhoMUGnzL26IS70zvWnQnG9LHf3kIYVMQu8r5nZ
	 iqCVc9jlpprqQ0uYRtqnRiF6lZVGAnrM0D5jmGWnZtw7p8NZYBYDNqfuMos2wfgCsFFNd
	 aUi3jO57xva+6+y/ZZdA3N+PuljITrkT/gVBfiUevxSSmUGKpQL5IuEe7Mz2aWn19ag+2
	 1w1xy35CTD04U9SJE3n30so6/VN1VizJVg3YTfx+/K66rPyk6Aj5Tamh9Vroqwl3Gtb21
	 FDmYrPuK0sWU5Gmmxpyp+26NPmEIOFftqDqp3Hc9vN0ze3tL3E+9xdDLxzuzvOfQaug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=DblCVvRR;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 123D3606A334;
	Tue, 22 Dec 2026 16:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 123D3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=DblCVvRR
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 9DD26C92FC; Wed, 23 Dec 2026 01:42:35 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1797957755;
	bh=zLIpAamjfVhb7+VvE5oHYxTD0+LR2AqlTkRClbDdGOw=;
	h=From:Date:Subject:To:Cc:In-Reply-To:References:From;
	b=DblCVvRRbRUAEYvRL/fVODk2d5vt1oaELYRvoALYgUk31uzMmsbhuUhwgLHbY4/5T
	 NTFV7jrAOVz2EqsqyCO8K61NxxsQMoH874sK1WedAuNuXdD/vzulHPURrfTWkeT61P
	 ftpWDl4EcKWid+q3wmHN+TTxlv3D5UIMs0cwr/wvZYuPIDwIa7563FAJIajBPIAD1J
	 OU3NIKeb2Dfsa8ma+y1zQE+dSiF6yRblCU/jH5HEM7Bvmn7FXKtQi/82uNTtfwS3V3
	 JAUkroP/6D1eQhlY/qU8Uoyp4TaDvR7INm4odjzzlA8Vmt0KsC+rLZvTYmKS7q3O7J
	 VUhQe8d72dokA==
From: Showta Ishizaki <zakinko@snowrabbit.org>
Date: Wed, 23 Dec 2026 01:32:45 +0900
Subject: [PATCH v2 0/5] ufs: fs_clean and fs_mtime of a 44bsd filesystem that is read-write
To: Alexander Viro <viro@zeniv.linux.org.uk>,
    Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
    Ali Ahmet Memis <ali@iusegentoo.com>,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Message-ID: <20261223-ufs-suj-0-v2@snowrabbit.org>
In-Reply-To: <20261127-ufs-suj-0-v1@snowrabbit.org>
References: <20261127-ufs-suj-0-v1@snowrabbit.org>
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

After Linux crashes with a FreeBSD UFS mounted read-write, fsck_ffs -p
of FreeBSD 15.0 takes the filesystem for clean and skips it, and
fsck_ffs -fn then finds many errors in it.  ufs leaves fs_clean at 1
while the filesystem is read-write.  The v1 cover letter has the
details and the numbers.

sashiko pointed out that the delayed superblock work can still be
queued when v1 marks the superblock clean, at unmount and after a
remount to read-only.  With a print added, both could be seen: the work
wrote to the superblock buffer after it was marked clean, and after the
remount also while the filesystem was read-only.  Patch 1 is new and
stops the work first.  With it the prints are gone.

The other four are the patches of v1.  Only the message of patch 4
changed, where the number of the patch it refers to moved.

I ran the tests of v1 again on UFS1 and UFS2 with journaled soft
updates, their check hashes turned off as in v1, on next-20261218 with
KASAN and a fix for fs_cssize that I will send separately.  fs_clean
over mount, remount, unmount and ufs_error() is as before.  For every
copy taken in the middle of writing, fsck_ffs of FreeBSD says "Journal
timestamp does not match fs mount time" and goes on to the full check,
and after an unmount or a remount to read-only it finds nothing.

It applies to next-20261221 as well.

v1: https://lore.kernel.org/all/20261127-ufs-suj-0-v1@snowrabbit.org/

Showta Ishizaki (5):
  ufs: do not leave the superblock work running at unmount and remount
  ufs: clear fs_clean of a 44bsd filesystem while it is read-write
  ufs: do not take a filesystem NetBSD has mounted for clean
  ufs: let FreeBSD see that its soft updates journal is out of date
  ufs: leave fs_clean of a 44bsd filesystem at 0 after an error
