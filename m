Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381244;
	b=MIzbOO2ie4YLqoZFE+gaR948uCBJYvo+gjM7/KgI2uzZzxmA2yd3M3C6LQcq60dwj2nk
	 7/iqN3f6rJIF7kSNeZEYFiwTw4rLq30FSeMCBG76Eovgsx6R6lHwqjWp3D7kou0gy1db1
	 /YRD1zV2mz/f+CQi58jA8QOhUVNigKFFeqU6jsy1pR5IMv3QyjYxZL6iIWwrjz4xGAlgR
	 d0sARkl44aowUJXw3RnzJvvYltZPK5mu4Z4nRlwJ33p5Fdq4doAP4tPbNc9qhD1LmWolu
	 B8w/cylgKig4WbGVTQ+LB8CYDLpYw/vEW9WNy6+7eGCk6wMwagPAEi7Hbn7ix9FFIaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381244;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OpXZOuvZjDsidwyR/yCeipVVAYo6yUf02U4WD8OhzbE=;
	b=jIXWDglTlhy7um8sjWBFxkUa6CoAOH4ecaA3V6h3EwajJcylytGRcNMcAlIBG8lLTljj
	 z935C3la/4uSNbbsUhNoH4KNA5koTftsYOsqxzNDECuxyYbkK/O7LNR77ZTynHwuY2nDB
	 1+P6rq1WbERFKTH+q7yrRTqhmRJ0nn1wRcTcwEqpCvrtdjFJwNK0026TrwR7IdhB2twCT
	 2851NwjtLEou2dayk/fDMrU+oSnUBB0CP+8BzgzVLCvaPBJAGWiLBTVpD+2AnfvGKifpo
	 UGEEz1CCsfTmnHmbRMsKYi/fI5vIVYi0pv/1/1Qqg4CPl7ecdsPm6K0/mMXDSN1Dkcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bw+AOzho;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F706606A339;
	Fri,  4 Dec 2026 10:47:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bw+AOzho
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCC341F000C2;
	Fri,  4 Dec 2026 10:47:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381244;
	bh=OpXZOuvZjDsidwyR/yCeipVVAYo6yUf02U4WD8OhzbE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bw+AOzhoqb7R84j01AINIAFTY9vRfVlbg7ayddYKLrEmQ+JrfaChDkm1mAk4Yghp0
	 QCzNfTiEUQ9JT6BGIqSD3FQLlipTNU9miFbsBqsnB+uBemcOeONTYu3WnlbrBvsmOU
	 /ECXkYeEs7xSgKmMmYfaDkU50W/Ze6O8xs90SPMM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tony Luck <tony.luck@intel.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	stable@kernel.org
Subject: [PATCH 7.3 614/742] x86/resctrl: Add SNC support for Granite Rapids "D" CPU
Date: Fri,  4 Dec 2026 19:07:58 +0900
Message-ID: <20261204100651.422620128@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Tony Luck <tony.luck@intel.com>

commit 0833bc1d4ad71144500f6ca8601672580624f24f upstream.

Sub-NUMA Cluster (SNC) mode divides available RMID counters between
NUMA nodes that share an instance of an L3 cache.

Granite Rapids "D" CPUs can enable SNC mode, so Linux must adjust
when SNC is enabled.

Update the table of SNC capable CPU models.

Signed-off-by: Tony Luck <tony.luck@intel.com>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Cc: <stable@kernel.org>
Link: https://patch.msgid.link/20261119184524.12846-1-tony.luck@intel.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/x86/kernel/cpu/resctrl/monitor.c |    1 +
 1 file changed, 1 insertion(+)

--- a/arch/x86/kernel/cpu/resctrl/monitor.c
+++ b/arch/x86/kernel/cpu/resctrl/monitor.c
@@ -381,6 +381,7 @@ static const struct x86_cpu_id snc_cpu_i
 	X86_MATCH_VFM(INTEL_GRANITERAPIDS_X, 0),
 	X86_MATCH_VFM(INTEL_ATOM_CRESTMONT_X, 0),
 	X86_MATCH_VFM(INTEL_ATOM_DARKMONT_X, 0),
+	X86_MATCH_VFM(INTEL_GRANITERAPIDS_D, 0),
 	{}
 };
 


