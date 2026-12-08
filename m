Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741575;
	b=gGpzz0Q7jSviB60pQyLA5Ii96zbeY7amw2Sxx+RV6pa/01FzDXxI/i32foIgIbb9i0vE
	 aJGTbtpNL8LaaAOhJ/Xf23F7Kfhfl4iL5YQHYW1kOaTAn6+rDa+5OhykmGDMET3AqX1AX
	 snBoWHl7k3B/gFLMmRkfJlzcXKa192dFx/qRxSoTDFB2muQ7kiCnCxlSDmJlSObQxtChh
	 q/FNYLXn0+C4cIuOag3697pOZuvKjE7uY2SHqTsov7dC3UM0szzG//GzV3tT4LKD8s6qY
	 tri+S3fblKYXPxEycSimGmUmuHoV36sSFvmBZNU7BCjzYVX+ovQZEXL7sWAroYHX9Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741575;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=sg/qAzlnaPT13uu2OMdg+C+XF0iFmsBqfzIOlolCs+E=;
	b=vXZEzSbZ6J7DTNenG0sSgtCDaFSX8VJ/WvWOlo/lw2g+O+zouqoP/7RPrNddYi0bhF84
	 CTRXfObQFjToXL98jFRGyu9mI0Bszu5FQWgTDBLUFRQjO2E041Fr6WCF1adxGMmWs3L1k
	 WFPg3v9zwdFGHhRQqYqlg55YgJizZa9GLf3GWE/0z0RGdTK+gqCv1R8MAVxZT4qdCNmM8
	 p1telOSlqGGE41YoSEgzIeHgiNhzq3N7ocuATXPS1IzC90lgyAhi3Nlgu0OkuSYWhteiF
	 NTz6OLESLLBij9KgpM6qCz8f14GDEGGUSSRAJknHKP7fScdzX0tqpAT7CLY67P0oGqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U++WQhgD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F238A606A31D;
	Tue,  8 Dec 2026 14:52:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U++WQhgD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 117C31F00A12;
	Tue,  8 Dec 2026 14:52:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796741574;
	bh=sg/qAzlnaPT13uu2OMdg+C+XF0iFmsBqfzIOlolCs+E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=U++WQhgD5/mRrWMVqqjgNb7iACEHjJARYnEgEdVnlYv6C8ZYaRL9kVBfxx48ahYSl
	 cxNkuIwRzSQv25eeJ0Qlu2Zk5cQOlOrw61GcoHSJxDbms3fFVtvBcd156CsFSNVPBW
	 hqVvgh2beICDBAiqhIk+xBTcldJtLEsFmxGteLVn3mj1ZeTg6N31VeGVY4K0jF8kla
	 QsxzJLryiavQDZ58WU7Hsuc2VazEYQn5r5MfBoqHE1PJBTkc/ZakOwbf4qrEdZ5tYU
	 o7bbLwr8ES7hb/9JSVzeQHTvVFDcNiHnPm18FaNbq2GXFupEVUVLzEakhJDJe74e0T
	 b1pouIelEJAaQ==
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Tue, 08 Dec 2026 15:50:02 +0100
Subject: [PATCH v3 10/33] mm/hugetlb_cma: reset hugetlb_cma_size if the
 arch doesn't support it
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
Message-Id: <20261208-hugetlb_fixes_2-v3-10-c58829b0625c@kernel.org>
References: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
In-Reply-To: <20261208-hugetlb_fixes_2-v3-0-c58829b0625c@kernel.org>
To: Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>, 
 Jinmeng Zhou <jinmengzhou22@gmail.com>, 
 Mina Almasry <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>, 
 Naoya Horiguchi <nao.horiguchi@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>, 
 Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Dave Airlie <airlied@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Andy Whitcroft <apw@canonical.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>, 
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>, 
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>, 
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, 
 Axel Rasmussen <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>, 
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>, 
 Christian Brauner <brauner@kernel.org>, 
 "Steven Rostedt (Google)" <rostedt@goodmis.org>, 
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>, 
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>, 
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, 
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>, 
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>, 
 Sashiko <sashiko-bot@kernel.org>, linuxppc-dev@lists.ozlabs.org, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2030; i=david@kernel.org;
 h=from:subject:message-id; bh=DK/e/Ek8RirfV+edapiRM6ZCJe8ZsTcvmzyai5ALWh0=;
 b=owGbwMvMwCF2/OVpCdfQ3ZWMp9WSGLIlJCU6n7afyyox3by4sb23Rtm5u64gkiPUtfHLseBzn
 /MdK/92lLIwiHEwyIopsgQF3zd4+XJdbbUbHzPMHFYmkCEMXJwCMBEOQUaGX1fkMx+G8LbfTBA2
 5/Fc/kFtue1vqRuZ1W6ON5f+vzHpByNDT9+9i78XqZ0+unnWFI66yBVtU5d4XFZ+Y8yvXTrv9fo
 0bgA=
X-Developer-Key: i=david@kernel.org; a=openpgp;
 fpr=1BD9CAAD735C4C3A460DFCCA4DDE10F700FF835A

With hugetlb_cma=, hugetlb_cma_reserve() reserves CMA areas for gigantic
huge pages. If it ends up not reserving anything, it sets
hugetlb_cma_size to 0, as it is the signal to the rest of hugetlb that
the hugetlb CMA area exists.

However, if the architecture does not support hugetlb CMA,
hugetlb_cma_reserve() only warns and returns, but leaves
hugetlb_cma_size as set by the command line.

Consequently, we skip the boot-time allocation of gigantic huge pages,
which matters on architectures where gigantic huge pages are allocated at
boot, like powerpc with the hash MMU in an LPAR, where the firmware
provides 16G pages. Further, we disable demotion of small huge pages and
don't clear hugetlb_cma_only, so gigantic huge pages cannot be allocated
at all.

This only affects architectures with gigantic huge pages but without
hugetlb CMA support, such as sparc64, sh, or powerpc with the hash MMU in
an LPAR.

The fix is trivial, so let's just reset hugetlb_cma_size like we do on
the other paths that don't reserve anything.

This has low urgency, as it requires passing hugetlb_cma= on one of these
architectures. No need to CC stable.

Fixes: dbda8feadfa4 ("mm/hugetlb: avoid hardcoding while checking if cma is enabled")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 mm/hugetlb_cma.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/hugetlb_cma.c b/mm/hugetlb_cma.c
index 3e5a30571524a..0a63197a9fc9c 100644
--- a/mm/hugetlb_cma.c
+++ b/mm/hugetlb_cma.c
@@ -249,6 +249,7 @@ void __init hugetlb_cma_reserve(void)
 	order = arch_hugetlb_cma_order();
 	if (!order) {
 		pr_warn("hugetlb_cma: the option isn't supported by current arch\n");
+		hugetlb_cma_size = 0;
 		return;
 	}
 

-- 
2.56.1

