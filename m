Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258956;
	b=RQ67RjL50OFyy+v2PJFtCV9B5mhWHoMFHnv63tXcbvCkm2/f7Ls1TassL02KpsBWLGu7
	 qAQ4U1MB6QkKdncUtlCn3PK/ZWydU1nT7mwbi5L4tG+1TjDJtFAK7gl0KTVICM5Vlxx4u
	 Sd91SCD2NbhgMiTwpvJO/yLFdtE4e+9xxb34WFQNAfFidTvp5VlMiW4oYGVgsXm9sBfqF
	 uRAb57B1n8QV0MBEENwH2kJS5gZf/s3u223hO9B3xes1kHkoA6B1h6CY0laCStOgdHTny
	 EpSY4RNNjHxy2TmNNsDLLlj7F9w+bRdn1nwhleqi5Lluokr97nloAUxJ1x4cArTVm2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258956;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Message-ID:Date;
	bh=rIE0KvOoUFZ5AQ1xIAATsugRYPenMiKvtnwqymEoxAI=;
	b=H5RNIcR49V0Z6y8vIrmlB+r0eYzHixHidvfluLGIQiVaECnjaUSNzux889Emsb+rK6iy
	 5USKIrSuu72vHErZPSXfeFor0h2SBttw65xUi7y0x7e8CHyZo84pY0UuM/5mCkAdr0TaT
	 9d5oeJ0djboJwHTyZ1pzNBOhul7eqtXVp3eBcdxpxG/jWDrgveUnjGLYSCwxAOe/BoOt2
	 PKcn7gNOHX1f0qsJhyyf1TJm583Hnc0NJe8lTYYzTY1MTWW6d3HByCi/ZxAVtf+GCE+aE
	 lbHaSrir/zE2ISghVL9O+S9qJzjCyPsVVMSHaToeQO4tVBNpDQCl9JedgAPIDiG5zWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D5F8606A693;
	Mon, 14 Dec 2026 14:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D5F8606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id CD04FC92FA; Mon, 14 Dec 2026 23:35:54 +0900 (JST)
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    linux-doc@vger.kernel.org,
    Showta Ishizaki <zakinko@snowrabbit.org>
Subject: [PATCH 0/2] fs/ntfs3: symlinks to a full path on a drive
Message-ID: <20261214-ntfs3-symlink-0@snowrabbit.org>
Date: Mon, 14 Dec 2026 23:35:54 +0900 (JST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list

A symlink that Windows made to a full path, T:\dir, reads back as
T:/dir on ntfs3 and cannot be followed.  The second patch adds
native_symlink=rel, the option fs/ntfs has for the same thing, and
leaves the default as it is.  The first narrows what ntfs3 itself
stores as an absolute link to the same shape fs/ntfs uses, a drive
letter, ':' and a separator.

They go on top of two patches that are still on the list:

  fs/ntfs3: fall back to the substitute name of a junction
  https://lore.kernel.org/all/20261125-ntfs3-01a-v1@snowrabbit.org/

  fs/ntfs3: preserve colons in symlink targets (Hungyu Lin)
  https://lore.kernel.org/all/20261029203457.59990-1-dennylin0707@gmail.com/

The first adds the helpers that the read side here extends, and
without the second a target such as C:/dir is cut at the ':' before
either patch sees it.  The series is made against the ntfs3 master
(6ad211033e3e) with those two in place.  On 7.4-rc7 it applies as
well, with the second patch landing a few lines higher in inode.c.

I checked the result on both trees with KASAN, reading the links back
on Linux and on Windows Server 2025; the details are in each patch.

Showta Ishizaki (2):
  fs/ntfs3: mark a new symlink absolute only for a full path on a drive
  fs/ntfs3: add native_symlink=rel to follow absolute symlinks

 Documentation/filesystems/ntfs3.rst |  8 ++++++
 fs/ntfs3/inode.c                    | 49 ++++++++++++++++++++++++++++++++++---
 fs/ntfs3/ntfs_fs.h                  |  1 +
 fs/ntfs3/super.c                    | 19 ++++++++++++++
 4 files changed, 73 insertions(+), 4 deletions(-)

base-commit: 6ad211033e3e31dbbc8c6c1b8a0949adc7ddf2e9
-- 
2.54.0 (Apple Git-157)
