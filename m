Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439855;
	b=mdQmdGC+KixirUGN0f1jwzzqSecQkhs00sY5iW9xuuBlI7OCOnjhPrnlbLrZab73Zg6R
	 VcuLMyKUAn9SimWZ5sOW3GKHITdEH50uJ5Lmr7vyhZLgvzlp60j1a+zQZztA/yO926eGp
	 7XIT77Z/ZE5oH7Qhc6tT3gFRqwbFqkpmML3YXTop7qJT/qazKEOyEzn7Sgbgr93lOgsJI
	 MpCEz90lhVEKO95pyvh2Pry9v5JQiFCAu3IXtfq3XtSRfmIxdtDD7kjw6hN2sM76eXGxc
	 r3XgCiRRmHyOpSY+//AiKhaklMuhptI1QTfrgGa2tX3c36L0Cs3+OlR8j2y49+yMfsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439855;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2u2hE1m4MES2eW/gYqvieHh8uF7sScV72bLe3CIUX34=;
	b=ZqqTzW2OAtxswrgvSZCRuE5HyDTkQDrmKB8b/S2OinMW7kgt6IE1LrDdo2CJEmSzKGUs
	 cqxYjg6R0nYEJYDNce6GPAcnSWod26VMnhHNkVTCLEWq0DKAHoj2GdrX1RkaIoXt5AMsp
	 4+R9nc9Z37FTiMG6RW0wX9GKkdcBdhQdiIv9/Kq5Mxvi59LxHL+o8lhtW4bmPtdohfBkx
	 DYKvqAURoEuJ4zlXaMRs+Q4H7OVgi0NyEOoQXiet3bvRCKpW0tgMzMazvSTFqyMxrTaaZ
	 e6H79Y9Qs9aOaBu1tamZYPN/jOThemenJTJX1v/NyvXN2moE/12bGSUISxiUf/MX8GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c+Ly2GPw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F1C606A31D;
	Wed, 16 Dec 2026 16:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c+Ly2GPw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD4CB1F00936;
	Wed, 16 Dec 2026 16:50:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439855;
	bh=2u2hE1m4MES2eW/gYqvieHh8uF7sScV72bLe3CIUX34=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c+Ly2GPw75dAuBfT6GLRYvbK0ADVS7/5wwPAdIkXzzUxQ2IzHsy1sj7W1vzv3mC7H
	 Je6NZ+4iSXAlfIj3IKM6zC64gFESaKvhlwJDjReivLly+YfFMotSEmQ/Pm9JhJt62S
	 UK432zceA03z0cfjS/+8hTd9egG9v6rT/KOy8u8U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Hilliard <james.hilliard1@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 6.18 797/986] nvmem: core: validate DT cell bits before allocating the name
Date: Wed, 16 Dec 2026 15:50:56 +0100
Message-ID: <20261216145348.020884817@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: James Hilliard <james.hilliard1@gmail.com>

commit 93d898d682dd0e514dde9ed3af95b0cd81fa1574 upstream.

An invalid bits property makes nvmem_add_cells_from_dt() return before
it frees the cell name. Allocate the name after validating the property,
and fail before invoking the provider fixup if allocation fails.

Fixes: def3173d4f17 ("nvmem: core: Print error on wrong bits DT property")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/sashiko-outbox-219531@kernel.org/
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
Link: https://patch.msgid.link/20261201232657.537736-3-srini@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvmem/core.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -807,7 +807,6 @@ int nvmem_add_cells_from_dt(struct nvmem
 
 		info.offset = be32_to_cpup(addr++);
 		info.bytes = be32_to_cpup(addr);
-		info.name = kasprintf(GFP_KERNEL, "%pOFn", child);
 
 		addr = of_get_property(child, "bits", &len);
 		if (addr && len == (2 * sizeof(u32))) {
@@ -822,6 +821,9 @@ int nvmem_add_cells_from_dt(struct nvmem
 			}
 		}
 
+		info.name = kasprintf(GFP_KERNEL, "%pOFn", child);
+		if (!info.name)
+			return -ENOMEM;
 		info.np = of_node_get(child);
 
 		if (nvmem->fixup_dt_cell_info)


