Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796014655;
	b=ItISIbD6TQp6hFzU4kfo+gORxeeFHrLpw+KaDH+tnvRxN2cGm9OcrCNRi9Yjx1nGw3Sr
	 Pf3UeAg0d1L6J6/khDsgeCoFikpmTyknP4QXBPDjV8EqV8fmJFFYEt1sdEn3BbTpf6y3f
	 Svx3oD4UPyiZ+9F1qVPT//Ixnzee5w4DefHvjOApC3/BZ+0RF95i7nSvM3VZyRD2h5P+W
	 ObVjydR9wr64boIRrLff3E7demyP+ogi5dML9Fg1/rWOhbjEnFpQQaWWn5x5zCfJq1y51
	 FbgQOr5CTBOyF90n2oCU+rIZvTVdYox22uZYaw+cbgM15xfMyoxmKDZlR4pPQx5fZZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VaBASytBZP6b+2Yg6iUmGwCG/WwKXYkkZ6D9RWRWjos=;
	b=I4twWF/gcFQiXps1ou9MuSNcL9GFqE7QiU2/kZxizs+k6YlGGxNpzomT9uTZwUfDcQId
	 6yJzWnUGEXMo5WokjeYsj6b84YlzjU4VQiZK+JCBnduJyM7pJxvIRkiOizXwe2wboRDNO
	 MDX0Io3+aXmrHY4C9zJFXzOtsPgHHH6xdCPcFxzbL/mBDehN8TzLdx/b4cT4zj7mRfViL
	 7wlNGvdQGX6Pz2RKliKQiqumFQcONR8P2NkN5ji5nDMI5D9RU9EJ1LYc2iaIJEueW+PG4
	 8JnIFMiFWZfm/jAyQ1S5K8aFukCSU7Xbt8LCDXfeG1eKBsWMC72o6YtY+EK+KmaK1ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=gHozJM9X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 472BE606A32A
	for <linux-fsdevel@vger.kernel.org>; Mon, 30 Nov 2026 04:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 472BE606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=gHozJM9X
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so6168275f8f.0
        for <linux-fsdevel@vger.kernel.org>; Sun, 29 Nov 2026 20:57:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796014652; cv=none;
        d=google.com; s=arc-20260327;
        b=GKX8Znvam0Z/sv+3Nl+Rgknc0G9Tb7ySQJm9BfANS5WnTMrrpctINUDjxk1ii7P8eV
         itgDN3zo/lzkmb12/WA3HYbgrf7HGTxmcPyZMP0l/BbxUs1QiZSUc+xx9FSMRdvyt69F
         SyX2ptudtcmb6oOXfzBP1AA1iyA5BKBRzpbXi4adtdr3pLtXA1id14+GTl7xf8lij51W
         GA9GWMdYJk+7OieQU48FR2f1EDT2evLn6N7G3CZBowgOiv+UtsyWpmcBGkk0RFHgeWA/
         uXK7A43RxADRyrEjcsr8FhlMJQg0si9sVFnj2Yoh975nsj/mnMbuwjKuVzloSFK04s8h
         ldIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VaBASytBZP6b+2Yg6iUmGwCG/WwKXYkkZ6D9RWRWjos=;
        fh=n/hTTQCQTsXH1Q3UHGCjkNfL0sc/YxpCEMPFiTmKHsE=;
        b=oc8FuazZKr7GvTQ3FZPGkJBZZG3v//1fbJcX3NuK9DE15jPlIIb+f5IG6NpgPfieuj
         /jr+uRBeoTcpjgMEmPQNYtTmltKz4F0Wh7xd1hjfaXPhF49PQ5hvN/Dj47FKlH+Xji/y
         D8dskfccL4tXbXFbOYUzgaqNLyVOEgh7Pr1Kp7uP+9x3Rt5oZvZKaWkMp24bcDz5508r
         Xvf/AZW6eQFZ9UtZO12WHUvYe17naOlTchkcikNQ7vJN2GaqA6zxtdDElJjcendn96rR
         gQkuJsG9ZHZXDMnChGLNQv8dAyHMcJwSJv9GzVME4M82IyhFm8DRSNXww3qNwnqM8cTJ
         3vhA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796014652; x=1796619452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VaBASytBZP6b+2Yg6iUmGwCG/WwKXYkkZ6D9RWRWjos=;
        b=gHozJM9XvTF4W+B5uFhT2KvXfTRK7oFClIH8ubUSypsYXM6l7EErd2pIo5boNGNX3N
         mthHOWXYybyJyhn7PoVFhw2uv69YOtesC219I1ZdGyajUNjXjlDABInxoneXncFIy09e
         +9jzyoYK9Bw1XNVFItmq0mY3xJT6+ewYPjdVe7kJSnL0BckRYTp09Am44YhhlRcL1U4g
         +iJMb82rCK0kYjHj9rNPdare8E3vcBHI0115PSYd9DZBODPtXRK5d1I1LOkuhrLGIrKK
         Tm17oq7mRnu8ehJUNIpaHVzEM6lwaJO7ZzPl13sKi4iFmLHbwsh3dNBqurfHX02EU6ru
         jnlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014652; x=1796619452;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VaBASytBZP6b+2Yg6iUmGwCG/WwKXYkkZ6D9RWRWjos=;
        b=X0nRdRFDW5sx2z1+JN0t4nqB21mWPoV8IklzYqrh+BSzan8FUo03uyeFLfIhTezEkg
         OhPizwa4B/7uFXyPt7I9PXEmG5WrW+g/+xRI8eMMQ0nlfhG9IVF5omZTGwYeqhQR1RYL
         uPpCMLmOKgqxgP6dlbTRQznVcsu42KyGU05/tQn/hUaCvhIZoVKZLgGa+y4AAziniUR1
         dydrRo4pnkkGJUaRT4ciMlEwsWHAbGb5lhfYVBhHhLl8itshxZ7dfmnDqZhxx3w+rI/e
         CvbaXm/nFzexl478p3o9DkU3MAUtQ8hkJdqJC2Z+Rh0es3hQRSF/ge6u8dFrDhgfYmS0
         Rm4A==
X-Forwarded-Encrypted: i=1; AL+hErEsMlBZwNAF+hFvmVYxhzsyMynQV05raSO9XMAg3VyRQjWglH50ziAeuNuNtnWBz6tNwaTPuEmv3bhmy1D9@vger.kernel.org
X-Gm-Message-State: APuU4Z/k1W49ms6hnh/z0cQ/tWuzUJ7WEOyai+QShUS9KlRczHQ/cKUU
	zJpoyDGmsXJF8qx46JDHUvrU2/+fX4J49gL+Jwy2b8MRTDRAWtoxKN8XJwf70glHweeDElkNNxv
	GYGpNIQPfCv3f2LwsYh8ZtUb7WDf9BYfEmm71LsD0cg==
X-Gm-Gg: AZFdTZeQYHDkKp6w5u11J67ODIY6KPIxgNtMhphRQwD5aVcTp8tYXxkEcCx8s5ZpHQP
	vchiF99G0oJUPXTJHVdzzdZfut+a2y8fpQiLcl/VxAH6UUXYrpiAUpoXv2wZEpB7//G5xFe16Kj
	OHj1WXA5v/ReCgMijNwdJjgCBVtuGh34qnbo7mCwraO99UxB+dYTUODRhQcVUyvTIlbwE7bqhlY
	uJA9d8T7V/FHqmr8BeTQsYWtXtWjztZDwpjS+3TCbff9dRBADalIpMJUXMo8uJ5A++1RfFjgver
	p4k0VxluwJdWGtggHQiYdx9UHpsMsGgOsE2w1mtOcZva0vtOBaAInn6P2653l5tiXTGn6r2tBQ/
	dQf2Z70JxiazJhiy2YHx1HnKJrZWEJdVg69GtEbQa1jF/AkIL+gOx6w9H6P88giEFgrmC/0fsUt
	2Wvmobjr5t4TXofhAsYXTpOHYnuLtTnF5qM882GbufQxsnH1lfVuRqZvAr
X-Received: by 2002:a05:6000:2383:b0:492:aff5:da4d with SMTP id
 ffacd0b85a97d-4aa545e244fmr86326747f8f.7.1796014652567; Sun, 29 Nov 2026
 20:57:32 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126013724.2533363-1-tanchi25@mails.ucas.ac.cn>
In-Reply-To: <20261126013724.2533363-1-tanchi25@mails.ucas.ac.cn>
From: Anup Patel <anup@brainfault.org>
Date: Mon, 30 Nov 2026 10:27:21 +0530
X-Gm-Features: Aa3M54oIrBjCoEOJ-cFo7n5d8rciUVe-wcl8LjcBX5Byr3CKBw90d_8bUGeIIyo
Message-ID: <CAAhSdy2L+ZSV8n77J7-XNbKSFbqbqbuh8f-cT=DWEe-K6P-21g@mail.gmail.com>
Subject: Re: [PATCH v2] RISC-V: KVM: Account G-stage page table memory
To: Tan Chi <tanchi25@mails.ucas.ac.cn>
Cc: atish.patra@linux.dev, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, tj@kernel.org, hannes@cmpxchg.org, 
	mkoutny@suse.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, yosry@kernel.org, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	cgroups@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, lkp@intel.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 7:07=E2=80=AFAM Tan Chi <tanchi25@mails.ucas.ac.cn>=
 wrote:
>
> RISC-V KVM currently does not account G-stage page table memory
> in NR_SECONDARY_PAGETABLE.
>
> Use kvm_account_pgtable_pages() to account for the allocation and
> freeing of the root and lower-level page tables, including those
> allocated when splitting huge page mappings.
>
> This makes G-stage page table memory usage visible through
> SecPageTables in /proc/meminfo and sec_pagetables in the cgroup
> memory.stat interface.
>
> Update the documentation accordingly.
>
> Tested on a RISC-V KVM host running under QEMU TCG with Sv57x4.
> The observed G-stage page table memory usage was:
>
>   100 empty VMs:                         1600 KiB
>   8 GiB sparsely mapped with 4 KiB pages: 16448 KiB
>   256 MiB mapped with 2 MiB pages:          36 KiB
>   After enabling dirty logging:           548 KiB
>
> The accounting in /proc/meminfo, /proc/vmstat and cgroup
> memory.stat matched the expected values and returned to zero
> after destroying the VMs.
>
> This reimplements the work originally proposed by Yosry Ahmed
> in 2022, adapted to the current G-stage MMU code.
>
> Link: https://lore.kernel.org/r/20220426053904.3684293-6-yosryahmed@googl=
e.com
>
> Signed-off-by: Tan Chi <tanchi25@mails.ucas.ac.cn>

Please rebase this on latest riscv_kvm_queue and send v3

Regards,
Anup

> ---
> Changes in v2:
> - Use the allocation order to calculate the number of root page
>   table pages, fixing a Clang warning reported by the kernel test
>   robot.
>   https://lore.kernel.org/oe-kbuild-all/20261126015340.s7bzBtEB-lkp@intel=
.com/
>
>  Documentation/admin-guide/cgroup-v2.rst |  4 ++--
>  Documentation/filesystems/proc.rst      |  2 +-
>  arch/riscv/kvm/gstage.c                 |  6 +++++-
>  arch/riscv/kvm/mmu.c                    | 12 ++++++++----
>  4 files changed, 16 insertions(+), 8 deletions(-)
>
> diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admi=
n-guide/cgroup-v2.rst
> index 9e3c67b02ae2..c79d6432ecc3 100644
> --- a/Documentation/admin-guide/cgroup-v2.rst
> +++ b/Documentation/admin-guide/cgroup-v2.rst
> @@ -1591,8 +1591,8 @@ The following nested keys are defined.
>
>           sec_pagetables
>                 Amount of memory allocated for secondary page tables,
> -               this currently includes KVM mmu allocations on x86
> -               and arm64 and IOMMU page tables.
> +               this currently includes KVM mmu allocations on x86,
> +               arm64 and riscv and IOMMU page tables.
>
>           percpu (npn)
>                 Amount of memory used for storing per-cpu kernel
> diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesyste=
ms/proc.rst
> index fa7a468e8edf..cd1a74da287c 100644
> --- a/Documentation/filesystems/proc.rst
> +++ b/Documentation/filesystems/proc.rst
> @@ -1208,7 +1208,7 @@ PageTables
>                Memory consumed by userspace page tables
>  SecPageTables
>                Memory consumed by secondary page tables, this currently i=
ncludes
> -              KVM mmu and IOMMU allocations on x86 and arm64.
> +              KVM mmu and IOMMU allocations on x86, arm64 and riscv.
>  NFS_Unstable
>                Always zero. Previously counted pages which had been writt=
en to
>                the server, but has not been committed to stable storage.
> diff --git a/arch/riscv/kvm/gstage.c b/arch/riscv/kvm/gstage.c
> index 0aace3215d3e..f8841136d852 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c
> @@ -162,6 +162,7 @@ int kvm_riscv_gstage_set_pte(struct kvm_gstage *gstag=
e,
>                                 return -ENOMEM;
>                         set_pte(ptep, pfn_pte(PFN_DOWN(__pa(next_ptep)),
>                                               __pgprot(_PAGE_TABLE)));
> +                       kvm_account_pgtable_pages(next_ptep, 1);
>                 } else {
>                         if (gstage_pte_leaf(ptep))
>                                 return -EEXIST;
> @@ -357,6 +358,7 @@ bool kvm_riscv_gstage_split_huge(struct kvm_gstage *g=
stage,
>
>                 set_pte(ptep, pfn_pte(PFN_DOWN(__pa(next_ptep)),
>                                 __pgprot(_PAGE_TABLE)));
> +               kvm_account_pgtable_pages(next_ptep, 1);
>
>                 if (flush)
>                         gstage_tlb_flush(gstage, current_level, addr);
> @@ -399,8 +401,10 @@ bool kvm_riscv_gstage_op_pte(struct kvm_gstage *gsta=
ge, gpa_t addr,
>                 for (i =3D 0; i < PTRS_PER_PTE; i++)
>                         flush |=3D kvm_riscv_gstage_op_pte(gstage, addr +=
 i * next_page_size,
>                                                          &next_ptep[i], n=
ext_ptep_level, op);
> -               if (op =3D=3D GSTAGE_OP_CLEAR)
> +               if (op =3D=3D GSTAGE_OP_CLEAR) {
> +                       kvm_account_pgtable_pages(next_ptep, -1);
>                         put_page(virt_to_page(next_ptep));
> +               }
>         } else {
>                 old_pte =3D *ptep;
>                 if (op =3D=3D GSTAGE_OP_CLEAR)
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index 6861c0e2728d..ab8d8c94a866 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -805,17 +805,18 @@ long kvm_arch_vcpu_pre_fault_memory(struct kvm_vcpu=
 *vcpu,
>  int kvm_riscv_mmu_alloc_pgd(struct kvm *kvm)
>  {
>         struct page *pgd_page;
> +       int order =3D get_order(kvm_riscv_gstage_pgd_size);
>
>         if (kvm->arch.pgd !=3D NULL) {
>                 kvm_err("kvm_arch already initialized?\n");
>                 return -EINVAL;
>         }
>
> -       pgd_page =3D alloc_pages(GFP_KERNEL_ACCOUNT | __GFP_ZERO,
> -                              get_order(kvm_riscv_gstage_pgd_size));
> +       pgd_page =3D alloc_pages(GFP_KERNEL_ACCOUNT | __GFP_ZERO, order);
>         if (!pgd_page)
>                 return -ENOMEM;
>         kvm->arch.pgd =3D page_to_virt(pgd_page);
> +       kvm_account_pgtable_pages(kvm->arch.pgd, 1 << order);
>         kvm->arch.pgd_phys =3D page_to_phys(pgd_page);
>         kvm->arch.pgd_levels =3D kvm_riscv_gstage_max_pgd_levels;
>         kvm->arch.pgd_split_page_cache.gfp_zero =3D __GFP_ZERO;
> @@ -828,6 +829,7 @@ void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
>         struct kvm_gstage gstage;
>         void *pgd =3D NULL;
>         bool flush =3D false;
> +       int order =3D get_order(kvm_riscv_gstage_pgd_size);
>
>         write_lock(&kvm->mmu_lock);
>         if (kvm->arch.pgd) {
> @@ -843,8 +845,10 @@ void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
>         if (flush)
>                 kvm_flush_remote_tlbs(kvm);
>
> -       if (pgd)
> -               free_pages((unsigned long)pgd, get_order(kvm_riscv_gstage=
_pgd_size));
> +       if (pgd) {
> +               kvm_account_pgtable_pages(pgd, -(1 << order));
> +               free_pages((unsigned long)pgd, order);
> +       }
>  }
>
>  void kvm_riscv_mmu_update_hgatp(struct kvm_vcpu *vcpu)
>
> base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
> --
> 2.53.0
>
