Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796138936;
	b=lsnQ1aD1povVkvIkBGwG3000n88i4x+F+INrDbV/4kB+H7MgtSpt7MRE8LFlrX6TomEW
	 1thUgifYaot8XRZW5f0ohQGYxe36E4qB3C0B7KeSSRF4cF7qMlL3WPkdElHQXSIgiUnS1
	 kFHXYenVY82IPsOvjRB4CQD3WYDYVtqS/dmI6mmLamdy1trBhC3LnTWgB68EymIDoszOL
	 ydd2MT42F70HXSw+kNj5ZJaLwKVs0vyWoSAzHzy4MOLAJdFE7E629zzOyP6u3nbnd/XMM
	 XkHjTBVsEJN9Pi6AifOLhdzzz1jWthAkD3Q3xsevG1b7usBGz1g0YU6hmQFnro6omHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PMSDKv+MvoLN1Pd53fPm4tuEi3hha8wpyhex5YpxkUU=;
	b=qd8NHroUO/vxpjSDduzSN5HFTy53PE4ozCMXl8wMEcS0VYGZG8UckFqIHU07ZjrDW2l2
	 tAlchioGnc4iWnTy0NLSZ8Y2h7w7i3kdxMYA87PO529FUL0VIbc8bU77durkPI0LaMsIU
	 aZvdgVaHtFvg+Xbc6CLZ1J0RqSIpfwNbXOQnGEFOtI1lr4PP/w0qPfbfeu2AszZEnY7oF
	 ZFfBeO0YoGnroNqdwfUrEORDiC+ZMKPUbmKeegfpLvN3OTXk114plIGgtjDhQeKKWJDsg
	 XVSh7zEgARPPskfiwwGcP+SVMnVHLTxvFe0URfbUwAi9lahNELYAwhKJNtyKXd9SH0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=jJV9mCwC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C0CF606A31A
	for <linux-fsdevel@vger.kernel.org>; Tue,  1 Dec 2026 15:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C0CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=jJV9mCwC
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so10062990f8f.1
        for <linux-fsdevel@vger.kernel.org>; Tue, 01 Dec 2026 07:28:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796138934; cv=none;
        d=google.com; s=arc-20260327;
        b=F7xipJNKl5bbnx48G3WQulsQ2QzN2E5vl9IPm8pKOXmw2K2LIuv4kRXh1jFmNiWGdl
         6rHF3CpLznDHkfKdgH47Y/NHBb1CdsdLZTIi2kmKXUoeGW+ZK+L09LwJqBoZP+gGgJQR
         yX8P+sRjAuEfS7uBh0NGfRlWHbzPX8vUQEtvbb9n8dZlilvI84+r9BWF+LacCvtrmHnB
         2wjRH96dJ86mrwdqW4acbMnrtHqKADiVVjAAW/YOcROj3bemlRP2FVTzxGRmZyyORdIV
         oFK3k+u5wMBeakrRYnOJbP1zdXjYkSqpSgoJCvbWnV7XIE6XZZ4fZOoz/0fQDhBL5lsg
         P5OQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PMSDKv+MvoLN1Pd53fPm4tuEi3hha8wpyhex5YpxkUU=;
        fh=LQ+t6A8u6tce6usHWBQ/fkTqS9bMaoRpTCAzKNP3nxw=;
        b=CTc2CAy/Hi6YQysmF/0oqK+YA1ZJAVM3ZAapZBHF+flXTwXRMI7PanunKbggV8W64a
         7FU5FgAouzejRI6ESqekG53O2XijQiDDY9Ryhi7ojcJ4Uvk/WLr3ObIq/aDPGDA9KzIP
         ejCtgQ6oOWF/R5wlbT4Z83FzKKw18fr0OxJEbhMjn08UsmHgiilLOz4CkgD7ueFWWdKA
         riIHKEPmodP1TmF8t3S/a88zx37oJHwZxB2tJrsxcgPso2X2Dajawvu8dSSbe61GKcmv
         T7R7LEjAbpamL+qwj8NmboyCLE97T55I/CIHdztpPSJm9930t9/342EZywzR5g0yszTF
         ItRg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796138934; x=1796743734; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PMSDKv+MvoLN1Pd53fPm4tuEi3hha8wpyhex5YpxkUU=;
        b=jJV9mCwC4YC5EYeYyTeyYlTDvxT/nq49+gjyKx21OPL+gKyOvX0Nuo8y6KEtiipk2D
         Gf8258kiczZU1o73hq9UPOTTu2JAdjj+y54t4fnIwIqv5oLaHq3EB+UFcgf6cU15/Ebl
         g7zUvPciYtYv3MPlzuX/4Od5aY+lcboU2X3UrbkbXgv2MOiB7y91V7M1qMlGWdsim7CL
         A5tvBFUZVu7KSaEESCdeYqVp9CxtFyMoZ53Z1YXYDQpPXLwXFW6L7M1UkgjQWaRC9dF9
         7WP6+Ryfa1kXGMeLyj2L/T+JKwvRF6gk2izC5w1httgjcFOWsWX40NOE2Lu/7CcTzErr
         8+jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138934; x=1796743734;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PMSDKv+MvoLN1Pd53fPm4tuEi3hha8wpyhex5YpxkUU=;
        b=Z9bC/HMr1Mi7qHWd8AV7u3nk5YihAVAz+ZPR6sm1LGFQ8I13QHGu6mnimZwpUhB2bO
         xJYgWLlW7EV9nvfjBNY49SubjuN2zt9MBS1oHp8fo3EydEzWrHpwtJlUChbbiKtmQJhW
         Q9g8Uq71QJQ8B2yGub8ilQUrIK6J5z6TC1ulARxbp6CRRkp3NfELPnMsFs2oyXGVMqtc
         a93xW4IuNpAy2ZK5C4oPsYeRos5J2Si550dYLr+zY1AIS02+oXZu1I+/FZsEIvr8fC6b
         xjG7xDUjTjQRBTYESmZyRJJwUdwCOjXujMFDDpbrLQDEUi4X5f+RQJHEUKiR1IgHKmfU
         vwFg==
X-Forwarded-Encrypted: i=1; AL+hErEM719rqcV0x4JSYrwscqbn8uXT22ZXUQY/yCGn+gP2y12ejKMPat5R3NOSsNGQt0gkyuriqJjODvT4OTAB@vger.kernel.org
X-Gm-Message-State: APuU4Z8Yjmhntc4/76TNfMx4w6oSP/mi0mAQjrEmWv23PFsQ62DRvRXM
	LhAwKGahKzIJeJ5XLwK/HzSUqIRcOSB+VR60yLyimjJ5oI4OCSbTr3f+VCDkAtJTMsMI6nCXZc8
	piB+3dohuQg1PGO8lRjgQ5qozffRPpbCKYjRjsMMNtQ==
X-Gm-Gg: AZFdTZe6Vg524tYEGPI8uQVjOlMv3uYxIfVuQpPC5YY99hx12RCptdblCpHKTvuvsnh
	hzSPty0a7LWSSy1745O9Hj88JaGj5Q7Ym0nP/bJon1tmu9a8Ki1OQKODP9XYp9nfgWcdd2Emq64
	OpYkfT4BETChbk1ty3APMrSstTcXbKLd+WRU9xr4ObsuxNnyMyMweIcjE4zdiINeZogk4p1hpfX
	qoZ7kzsuoOqlpNaWFVxXAYI7ky71TCp3QOEvW3FiumdJtRk82IwjJNG6TeyzXmZb2X7QvRWmhNY
	Vab7YenrOor8asO3GOgKeLSnIrW2KUeckHBi74X7SmEzKpJLQoOZZgoV98aj5JzxqzGMZl5agOx
	LP6V3oEn76JJ8QsnpbQ30V5K5/vLWw1E1OP/v+zdYtHoPCKiai349KXDATXya0e//w58ZCIJcN0
	3vm5CnU8pzvol0e3wGqhU6NHwr7z0fYHbDFxZCU2dpMJZOQ1zyc7lZA7Y=
X-Received: by 2002:a05:6000:4b15:b0:4bc:ae6f:3b64 with SMTP id
 ffacd0b85a97d-4bcae6f3c91mr30948534f8f.13.1796138934058; Tue, 01 Dec 2026
 07:28:54 -0800 (PST)
X-Mailing-List: linux-fsdevel@vger.kernel.org
List-Id: <linux-fsdevel.vger.kernel.org>
List-Post: <mailto:linux-fsdevel@vger.kernel.org>
List-Help: <mailto:linux-fsdevel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fsdevel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fsdevel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fsdevel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130143609.269283-1-tanchi25@mails.ucas.ac.cn>
In-Reply-To: <20261130143609.269283-1-tanchi25@mails.ucas.ac.cn>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 1 Dec 2026 20:58:42 +0530
X-Gm-Features: Aa3M54oRqz7lTT9KTIjfc3-ifEG_InMJwvnD6k34IeNWLAYRof6KJXaEONdaBbg
Message-ID: <CAAhSdy1kUxK2_LQYN1pDj6QnnsnL=2BKGRuzroMCKOBp=MG2pQ@mail.gmail.com>
Subject: Re: [PATCH v3] RISC-V: KVM: Account G-stage page table memory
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

On Mon, Nov 30, 2026 at 8:06=E2=80=AFPM Tan Chi <tanchi25@mails.ucas.ac.cn>=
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

LGTM.

Reviewed-by: Anup Patel <anup@brainfault.org>

Queued this patch for Linux-7.5

Thanks,
Anup

> ---
> Changes in v3:
> - Rebase on riscv_kvm_queue.
> - Move page table unaccounting to the RCU callbacks to match
>   the deferred freeing of G-stage page tables.
>
> Changes in v2:
> - Use the allocation order to calculate the number of root page
>   table pages, fixing a Clang warning reported by the kernel test
>   robot.
>   https://lore.kernel.org/oe-kbuild-all/20261126015340.s7bzBtEB-lkp@intel=
.com/
>
>  Documentation/admin-guide/cgroup-v2.rst | 4 ++--
>  Documentation/filesystems/proc.rst      | 2 +-
>  arch/riscv/kvm/gstage.c                 | 7 ++++++-
>  arch/riscv/kvm/mmu.c                    | 9 ++++++---
>  4 files changed, 15 insertions(+), 7 deletions(-)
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
> index 66e25b6b4743..241f4c19ca18 100644
> --- a/arch/riscv/kvm/gstage.c
> +++ b/arch/riscv/kvm/gstage.c
> @@ -24,7 +24,10 @@ unsigned long kvm_riscv_gstage_max_pgd_levels __ro_aft=
er_init =3D 2;
>
>  static void gstage_free_page_table_rcu(struct rcu_head *head)
>  {
> -       put_page(container_of(head, struct page, rcu_head));
> +       struct page *page =3D container_of(head, struct page, rcu_head);
> +
> +       kvm_account_pgtable_pages(page_to_virt(page), -1);
> +       put_page(page);
>  }
>
>  /*
> @@ -182,6 +185,7 @@ int kvm_riscv_gstage_set_pte(struct kvm_gstage *gstag=
e,
>                                 return -ENOMEM;
>                         set_pte(ptep, pfn_pte(PFN_DOWN(__pa(next_ptep)),
>                                               __pgprot(_PAGE_TABLE)));
> +                       kvm_account_pgtable_pages(next_ptep, 1);
>                 } else {
>                         next_ptep =3D (pte_t *)gstage_pte_page_vaddr(pte)=
;
>                 }
> @@ -379,6 +383,7 @@ bool kvm_riscv_gstage_split_huge(struct kvm_gstage *g=
stage,
>
>                 set_pte(ptep, pfn_pte(PFN_DOWN(__pa(next_ptep)),
>                                 __pgprot(_PAGE_TABLE)));
> +               kvm_account_pgtable_pages(next_ptep, 1);
>
>                 if (flush)
>                         gstage_tlb_flush(gstage, current_level, addr);
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index dee36dc77c8b..e92d564f9c77 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -802,17 +802,18 @@ long kvm_arch_vcpu_pre_fault_memory(struct kvm_vcpu=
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
> @@ -823,8 +824,10 @@ int kvm_riscv_mmu_alloc_pgd(struct kvm *kvm)
>  static void kvm_riscv_mmu_free_pgd_rcu(struct rcu_head *head)
>  {
>         struct page *page =3D container_of(head, struct page, rcu_head);
> +       int order =3D get_order(kvm_riscv_gstage_pgd_size);
>
> -       __free_pages(page, get_order(kvm_riscv_gstage_pgd_size));
> +       kvm_account_pgtable_pages(page_to_virt(page), -(1 << order));
> +       __free_pages(page, order);
>  }
>
>  void kvm_riscv_mmu_free_pgd(struct kvm *kvm)
>
> base-commit: bd68956997dddcc3b1a7dd2fadadf584529027a1
> --
> 2.53.0
>
