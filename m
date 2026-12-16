Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438695;
	b=EoquKDtkMrWsGfK9xt05ZCiSFznbIXu4o6OFokQoTlTQgOcSuJ+uqMJpYZ1CbRESCM18
	 cddD7KC/5HUM5efcT7WjCDfwbCVpdLZH+gKf6zAMT1SDk31lEwEP7yIIug2q/dnfF8+73
	 RrMtVW9WPwcCf9b4i56ohXAdKZWccDSav3PpLJKIta/Vf8Im/S8tAH9hDiIDj4+VHzDiZ
	 1DalmRJFmYk3GZ8KWQlzVLnngF9FhXl7OsztK5eTZN32BXt13VzlDfzzbofsEzjIWXNa8
	 GgQuDCmoBE7BkjhpRcRwa5XX6gBGHnkvJrRoEleoSXEtX+GjE7uUZPBmLjLbjMMA25w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438695;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v0B2uS0AzhVMG3+jZyTzw2rOOoNqQtMLbLK78DObyUg=;
	b=F3QgXpyneEp9Buqk1epNfZGaMBnD+lK+MQqB2yZkdBdfcoKMMdcQGW9/4kJyYnrQmHu1
	 AoojHhYVD4QiHzPwixmRLNHc0MlF1sVDDtWEQc6M9M1fIaIt78agtjPue/D3+QWfSVevY
	 fAe6TjB+IVmtycLmN5JXyw0Z2aoOedf5s5UjqYdoAoB0h9II0rmYNZ+dwQKTK5rRTqhft
	 lQeiqZAirdbYKZeTjis/XDWJCzMnOLv5uy1KPxPv84/x/GKsI033sPd4rFID2fJheGhF0
	 OWTd5Dar17gcLW/ioIRCwvZjTBLfObABUFIOLO7Krii+ceS9fPi60nCwF2T3T18DKYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LQ4qJg2b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 210D6606A32D;
	Wed, 16 Dec 2026 16:31:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LQ4qJg2b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 748711F00936;
	Wed, 16 Dec 2026 16:31:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438695;
	bh=v0B2uS0AzhVMG3+jZyTzw2rOOoNqQtMLbLK78DObyUg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LQ4qJg2b/ajOHw+Sh3MjXD29LUTaWc10sSUEkw5/VghkX8qTBT9nRHa3ZIdsDGb3d
	 +yuFWA+4hn4uTIEb+ot5YQL++jwDzh1K0pB+Zkkplzj+BVzX64g912I04bu3EmPjIF
	 1V1jzWjQanY+Vxk0HDh5aasJbjr6v6+TWGQ4JHII=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jules Mercier <jules@les-mercier.fr>,
	Peder Bergan <peder.bergan@gmail.com>,
	Miguel Ojeda <ojeda@kernel.org>
Subject: [PATCH 6.18 396/986] rust: bindgen: Preserve sched_statistics alignment
Date: Wed, 16 Dec 2026 15:44:15 +0100
Message-ID: <20261216145338.671069968@linuxfoundation.org>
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

From: Peder Bergan <peder.bergan@gmail.com>

commit db75368a8696a63ba83b56ad8420f1e2fe3b32a3 upstream.

With CONFIG_SCHEDSTATS disabled, struct sched_statistics is empty but
still cache-line aligned. Bindgen omits the alignment of the empty
type. Bindgen 0.73.2 also stopped forcing padding before over-aligned
fields, so fields following stats can be misplaced in the generated
task_struct. On the reported arm64 build, Rust Binder reads the wrong
pointer via CurrentTask::mm() and rejects mmap() with -EINVAL.

Make sched_statistics opaque so bindgen uses the C size and alignment.
Rust has no callers that access the fields of this type.

Reported-by: Jules Mercier <jules@les-mercier.fr>
Closes: https://github.com/Rust-for-Linux/linux/issues/1269
Link: https://github.com/rust-lang/rust-bindgen/issues/3549
Tested-by: Jules Mercier <jules@les-mercier.fr>
Cc: stable@vger.kernel.org # 6.12.x (Rust is pinned in older LTSs)
Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
Link: https://patch.msgid.link/20261123-fix-schedstats-bindgen-layout-v3-1-ef7e83c32b42@gmail.com
Signed-off-by: Miguel Ojeda <ojeda@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 rust/bindgen_parameters |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/rust/bindgen_parameters
+++ b/rust/bindgen_parameters
@@ -23,6 +23,12 @@
 # warning. We don't need to peek into it anyway.
 --opaque-type spinlock
 
+# Bindgen omits the alignment of empty structs. Bindgen 0.73.2 also stopped
+# forcing padding before over-aligned fields, so following fields can be
+# misplaced. Making the types below opaque preserves their C alignment.
+# https://github.com/rust-lang/rust-bindgen/issues/3549
+--opaque-type sched_statistics
+
 # enums that appear in indirect function calls should specify a cfi type
 --newtype-enum dma_data_direction
 --newtype-enum hrtimer_restart


