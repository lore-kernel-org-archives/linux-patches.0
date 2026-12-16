Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440710;
	b=taYh6QWDYVwQ0g0gPv14YOSOSfy9z2EomszZQT/8pKIx26m/OXV9sOH+nrAUWI8dqxBd
	 PsUceZIMlqnPqvw4hb94QQzOIi7lIqzC5YNjpyhtYa5pYvvE6RKrQArmINm5ra34AMEE9
	 K1YOoWJvvTdZzGbvXNCiEssyCQ2ZO9dfpoAQAI3woLF1h+7gviFLddm4Sw5QmgqP2/bsX
	 gRRgumVsE4GPgsgBCXPc9SQUEvP5nbu0DbMjji8zVrPbKtG5T6XXl/uQOyjPM6sHx0f5N
	 9zbc++BGFSe0miJu8mxvtOQQCPXPRQ5iFlqlbVWt7NkzYg77NFhTIVuMwf3HHBrte1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440710;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LyYvJb68bzncZNA6F9UiTZnoEBKylFz/4VsLO2cdpuM=;
	b=fBZv8ld6Q0qvHbRx7CfydW7890sWdbiIca8EaQweIPPY+43pOz/2ogPVXA4vWx/tIwGT
	 zA0u25LRti/TLLQuSvOyjn/ICkrCMFqfRr3Q8vitT90bz0HDSULCil11WPjy+VKzUl5xS
	 2RYC3c9pEq0sIh6IOkt8+wVouWgxfrp5SFwERPpS/AvB+UbULYDvQUAsXr7GqZbzblOLl
	 w+Ls1DV8CDyaUfJ7uEDenMV8uQPh+RoAUkwB8+qVCJtBIkVxTF2pbvEXVR4x7tZePTKZo
	 yzFC649ZKlHEJ2YEkMH1jKK6OcXEF6Dg665zlGVeL9uuzoP0wsm+rVrpDa/zlSoJS3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NqnUs3kA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3C4C606A320;
	Wed, 16 Dec 2026 17:05:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NqnUs3kA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C04C1F01565;
	Wed, 16 Dec 2026 17:05:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440710;
	bh=LyYvJb68bzncZNA6F9UiTZnoEBKylFz/4VsLO2cdpuM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NqnUs3kAQeRMpD/putY5RoLL4ehOtZ9t7YbAADMyevkhTMWuUko5kSjFaSvIUcOvG
	 c1kQP7Ys5WvMpHXkurXW18saTph0C2LpLolPzh7wRT2iUXMq8TnjZ8egby+TXa1HFx
	 2z9cd8uRzQJOF880x8+1fh1kt1OWkh6AdAQiICtc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jacob Keller <jacob.e.keller@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Rafal Romanowski <rafal.romanowski@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 165/747] ice: avoid rebuilding if MSI-X vector count is unchanged
Date: Wed, 16 Dec 2026 15:43:55 +0100
Message-ID: <20261216145310.137815470@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jacob Keller <jacob.e.keller@intel.com>

[ Upstream commit 922683498e847ef8b2db14afb2c52b7184dde466 ]

Commit 05c16687e0cc ("ice: set MSI-X vector count on VF") added support to
change the vector count for VFs as part of ice_sriov_set_msix_vec_count().
This function modifies and rebuilds the target VF with the requested number
of MSI-X vectors.

Future support for live migration will add a call to
ice_sriov_set_msix_vec_count() to ensure that a migrated VF has the proper
MSI-X vector count. In most cases, this request will be to set the MSI-X
vector count to its current value. In that case, no work is necessary.
Rather than requiring the caller to check this, update the function to
check and exit early if the vector count is already at the requested value.
This avoids an unnecessary VF rebuild.

Signed-off-by: Jacob Keller <jacob.e.keller@intel.com>
Reviewed-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Tested-by: Rafal Romanowski <rafal.romanowski@intel.com>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Stable-dep-of: 3ce88c9ab2ca ("ice: lock VF config while changing its MSI-X vector count")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/intel/ice/ice_sriov.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_sriov.c b/drivers/net/ethernet/intel/ice/ice_sriov.c
index d33a761cfdc04..9dacb33f37dd5 100644
--- a/drivers/net/ethernet/intel/ice/ice_sriov.c
+++ b/drivers/net/ethernet/intel/ice/ice_sriov.c
@@ -1101,6 +1101,12 @@ int ice_sriov_set_msix_vec_count(struct pci_dev *vf_dev, int msix_vec_count)
 		return -ENOENT;
 	}
 
+	/* No need to rebuild if we're setting to the same value */
+	if (msix_vec_count == vf->num_msix) {
+		ice_put_vf(vf);
+		return 0;
+	}
+
 	prev_msix = vf->num_msix;
 	prev_queues = vf->num_vf_qs;
 
-- 
2.53.0



