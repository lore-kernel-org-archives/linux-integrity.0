Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796700160;
	b=Szu4WhMOluBNzP1zL02YlHP5B9dVmVylt4isc3gMZ6eHmcnqm9JSZSsq8pyWtB5tTMgz
	 JBoIsi/AARgH4VEHqFhLBy4jchPZZ+xAcbE5D/of7HpuJR+xptnkSUKsIwve0mrLUKnrN
	 k+r21jupYSlvNKbs1Itx9GDsMR0jP7yo0H4FCWk37lcmRauuouQYJpSAWmo86ZEkztjKA
	 +HLLbpB3bxwBq3FWIZhJ+7atcZxjRY8XS0wiKHsoy4Ccq7qy+zEpGEIONe6H/txxoAK/y
	 DL/wmG+F2OLoYKMt9l2DZzew1IApJcfsXsQCddEPeowmRRpDiVZnTFlLIuQfh5K54Xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796700160;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Content-Type:
	 Message-ID:Date:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=gVZGMUlOfab+bVoIUSKQtBpFuWtiLYjMUdaQzdrFNso=;
	b=gL2xnIKTCr1+ZKmfPrhTbGCPGAlrHmdsLL5UgqT5VKCpewdzXQaqoyfHWNHki2VZUf3/
	 Z6ZXzwtn4O10Ldm2/ZIQysp+vKbIr0+02xjeBJEB7dyzgLo2FzgAjJc+uzczxGDt8HxWp
	 NYLiJat7qEPhYR7sQjIz1NCp6lLvKOrf+rxf1Pw5iFhSKzpNQ66uiKg7MlPSR0/p9pCsO
	 PCjWyORj/OaDJsIqXNdqxnErB1PhJdu3dEGR9dg4WwdjkFNAPDL806phwt0EsMc1sT4ov
	 rSPoFw0xwSc8h8WR83JLvoIfe05CBB3xzFScb1GjLM1ZRQFb2EbkPGoLE8ihjgDL0VQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FzWbemnx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.33
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010033.outbound.protection.outlook.com [52.101.85.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E0E1606A31D;
	Tue,  8 Dec 2026 03:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E0E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FzWbemnx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kY707xuesBhZKNDgz38uClGyZSxvDA/C2NBLRUc38GFH8Im6qdItttHXT+GELGcdHLC4CrqJFtspNNwMeRQ8FXB+/6JlwwtAkd3AJ+nlNKbznt/pnqqx0nWZDSB2iDnQ4nNawv7yugJRvMmVin1OAVYfYynzgkOGwt6rYs1IEESwO8Eitq+gfxR2Jk+P9GkbM994Zw7a0Z9a7EeNwiRrAkXS7ru8Z+WzD85lFedPEqpPDyuFYlnTQbcR79mGNjAf0vIxEeuFmzWb/73s6Kg2NyKjtOujLLeTTMGcgxK3evTEVd8YZH/iM/AAGKPBdi37131IPdhV/hS3DCbt8dUMWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gVZGMUlOfab+bVoIUSKQtBpFuWtiLYjMUdaQzdrFNso=;
 b=ZkyxAhG+7ZjnLLGK11dFiO96ffP2AeWNSNIezq5TjXREXOKzzsxS43u4OgayU1C4mPaoOSk23slIpeewyKQ23GRj66MTUVvhoX9k38cv5whZz+VmaHlFCLiSu5AYVjw6G/7Oq5x6FJYnP3AkeK+AUeqHoT95ZzmCtfuZi+NJ3au8pxUZUASAcA59fZG3EsTVEl5euJElMrAjR2gs4yzgBFaf/afh3LRJp9c4d+PVDF9zEV3oaYShoI5h87C13IPYywj2kXPny+X4C8MlnLB9e7d9bzP3GtZcM7DoQdcFcm6jDvxP0fJZutBTqXZuEGLjQD2E7R8ZEfyX3HJaBpYnXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gVZGMUlOfab+bVoIUSKQtBpFuWtiLYjMUdaQzdrFNso=;
 b=FzWbemnxI67F0qVMuEfBe3M4qUlH+0llSnItP/+y8Gl2eoYex1ioaMF/m2fNtixvzmWRDU1LXAC0npeBOSrp19DzEOlFQDMAyLgVy7Ilvq7xJjIEaAB0VHd3PkD/xCs9PhXfyj63zDyBaVQlBGPSrOAGr+wN13np8i5NwR56CVk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5852.namprd12.prod.outlook.com (2603:10b6:208:397::21)
 by LV0PR12MB507217.namprd12.prod.outlook.com (2603:10b6:408:3b7::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 03:22:37 +0000
Received: from BL1PR12MB5852.namprd12.prod.outlook.com
 ([fe80::411e:64fb:ad4c:b41b]) by BL1PR12MB5852.namprd12.prod.outlook.com
 ([fe80::411e:64fb:ad4c:b41b%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 03:22:37 +0000
Content-Type: multipart/mixed; boundary="------------Nl30MLcKuKMLD8shXT6Refqt"
Message-ID: <7f177b4d-c06e-47fc-a074-0f1529694e38@amd.com>
Date: Mon, 7 Dec 2026 21:22:34 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] tpm_crb: 500 ms delay per TPM2 command on HP OMEN 15-en1xxx
 (board 88D1, BIOS F.30) due to broken ACPI STRT _DSM
To: Nasrollah Hilmi <nasrollah.hilmi@gmail.com>,
 Jarkko Sakkinen <jarkko@kernel.org>
Cc: linux-integrity@vger.kernel.org, Peter Huewe <peterhuewe@gmx.de>,
 Jason Gunthorpe <jgg@ziepe.ca>, linux-acpi@vger.kernel.org
References: <CAPuGFs2V=0hS8RugLFDxtBV4+cneaki3ph9GObwhr1RjhDyWJA@mail.gmail.com>
 <2ee33c62-5767-4a21-9c83-fd64a671ce00@amd.com> <axcvg2JTSQShx2pZ@kernel.org>
 <1fb78539-2710-41fd-9252-a301f764b488@amd.com> <axczYAmJr6l-l50U@kernel.org>
 <CAPuGFs06O_3-6QFBh1saD__1zHLPvaK5KFoaoViR9aRo8gKJoA@mail.gmail.com>
Content-Language: en-US
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <CAPuGFs06O_3-6QFBh1saD__1zHLPvaK5KFoaoViR9aRo8gKJoA@mail.gmail.com>
X-ClientProxiedBy: SA1PR04CA0008.namprd04.prod.outlook.com
 (2603:10b6:806:2ce::13) To BL1PR12MB5852.namprd12.prod.outlook.com
 (2603:10b6:208:397::21)
X-Mailing-List: linux-integrity@vger.kernel.org
List-Id: <linux-integrity.vger.kernel.org>
List-Post: <mailto:linux-integrity@vger.kernel.org>
List-Help: <mailto:linux-integrity+help@vger.kernel.org>
List-Subscribe: <mailto:linux-integrity+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-integrity+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-integrity+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL1PR12MB5852:EE_|LV0PR12MB507217:EE_
X-MS-Office365-Filtering-Correlation-Id: 20e85b91-ecca-475f-6371-08df54da81df
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|6049299003|376014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022075727099003|261026140227099003|261028144727099003|261021121427099003|261026121527099003|261021123027099003|261022105027099003|261009223027099003|5023799004|4143699003|11063799006|6133799003|4053099003|4013099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	TSnAtG9JSVjYDmJ9HXwc+R5RPcEx48bgzMu+05GwbLUhg/WxQe8txMDPpPWrFlHLcZ4uoYKY/fOTo1wiVfxiv3Ep1MM9taYsy5GNwj2zndZkKc8EPXJzMFfcfbfuD9gi5oh7pptm8skd3PVvjN4udP900s2WcKKU7ThhbwG7sSGj9NqtjMxCfRpB+MMOynnO222uYFLbuYmR68FOpoxsfLbDCxFHZSI9XsCEvo04bp1iMTBTxp2F+vpKZ833JKQ37Bz7K9cpGGbMQ0wqv3Ffq49hizHVIJ+JU3ssHNUftEAU6Dn5Zs/nZfRPbH/eIWDlMAJjfoqSOYIrCmx7r3s0F7PAKA1EsTvphjitx2zLZp7to/khYcP6pDuMGIL93brInP8+sArBJleDkPimqZmFFvOugnr6eqwt/RuZsZlaXzOjeNKrqoRb8KVzWqF90RD4d30O+tNKsNTtbQqTa3E6ldiVyLUyatShsp5y4UbpWc87wLuIlUBmDjRBewDlOmDsM3/h8zETqkAx1vAHGh91DLYTH9zKPXfGWMRgUrFycjFubYwfky+tu6wd0vGcwMErpuCz+jvZYv4iuiztBGdVVJWII30GhTJj77fEO4pn2Btozga7fmO3toiJHrK89iTp
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5852.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(6049299003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261026140227099003)(261028144727099003)(261021121427099003)(261026121527099003)(261021123027099003)(261022105027099003)(261009223027099003)(5023799004)(4143699003)(11063799006)(6133799003)(4053099003)(4013099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WFlhd01nZXZGbXorckk3Zm5OR0NBckdQY3IyWjkyZkhrelhBVlhOK3pQTTcv?=
 =?utf-8?B?dWllVUhSM3VSMjFRSTJFVzYzVzMzWjBKN0hoMStvUjRsd0hDMHl6TlIvSVpX?=
 =?utf-8?B?aWN5N2ZNNzVCOUhEQXYzSjdHK3JQS3hYemJvRVA2Zmowc3dRV2NBVW5wQzcr?=
 =?utf-8?B?NEFTZVk3YVJ1Z0pGZ2FBY3VRVFgyN3VNMzcvRzBQZnVSUVdiRldTT0tlRFh0?=
 =?utf-8?B?UHpYMk1UZ0J5Um8yRjN6a0o4cy80dGp6dmI4S0I5Y2lHS3V0OUhQeVFTbWI0?=
 =?utf-8?B?eFlzVU5xc0tMYmk2bmwrRW0xcFU5K3dyUU05Q29vT3EvdWlsTTFVUXVMZkls?=
 =?utf-8?B?ZUZhZVIwT05sUmdiUSs0eDJTZ0trbnRCNUFBanRFSnljOGtBby9WbThoWnQ2?=
 =?utf-8?B?cHk0ajdaaEVsYTNVMDhpdXZPQmNnWUtYYk4yR1IwelR3cHloM2lTaFNqK1lE?=
 =?utf-8?B?L25zK0QyVHpUcjBCMWR0TTVobzFkYmhnUlNiY2R0Qk9PUHFCclJWeHU3MFlQ?=
 =?utf-8?B?bW4rQklxVGhvOXdRaGkvK1h2WnJkcXJQZHhHNFo5ZDI1T2dZVUpxYVZWaGg3?=
 =?utf-8?B?WU9FYTZGMmd1c2R0aWw3VEwvQ2FLUGErZ2tMT2hFOU51aURrRlBWQTQxQmpH?=
 =?utf-8?B?Q2xJeXFZVEVabFJuVGdEMHVORDlGS2NiWnVRWWMydmxZcGl3ZkxBaHZBUFJY?=
 =?utf-8?B?cldYZ20ra0NiZU8xUDRVWFFuWHlVZWFYa0k4amNVSzJNTG1vWHBWek1QTU90?=
 =?utf-8?B?QktuK21pN3hXT2NOZHB0Mll4RjVzT0tGRnB5K0lmOXlhaUZmOHV5UVk5cVFw?=
 =?utf-8?B?WjBRb0dVbTI4QUVyQ1ZOZ3VxT0NqemlxaDdqSE1xS3VJY0lIdVZPUUlaUit6?=
 =?utf-8?B?SS9VWHpZUHhsTXEyMndYRnNPK3ovQkY1ckhZL1M2c0ozOFlkR3U3N2lONDRH?=
 =?utf-8?B?ZFhZM3hzREJOaEE4VVRKNWNRd20vK1lZQnRXUE5ydjk0cVprU050WDZaZVFl?=
 =?utf-8?B?T0d4dGU4OVkrMVY2d2Z5emhFQWZLMFVVR25iQXZKY1B4eEh2UVRCL3Z1ZmdR?=
 =?utf-8?B?bU5YUjl5TStvS3FrcSs2L041NTljVXRacjEvVlh5Q1crS0w3RXhyZGZSSys4?=
 =?utf-8?B?Mi9PaEt3SDJnclpMd2JOeVU0NDBnWmZQVkRIZzJLMDJaaUgxSldKeDVPSDhq?=
 =?utf-8?B?Q3lWcEJaTDJQdFNGZVlFWUtxTU1qYWxFcHo5S1ZNV1o3a2dNcjk5aFFNWHlp?=
 =?utf-8?B?V2owRmp5RUJsZkVxaE5EejRZRjlBSlB6cXdodnlJMUdDdyswYlIrVTBqWkdU?=
 =?utf-8?B?bEFtZ3F6WTVLR2ZrN1VkRTlCN1kyS0JHOExpUkJLMHNaRXBVdjNmNGlTaWF3?=
 =?utf-8?B?MXlOKytZanBzcFlkaGFRcjVEcWVTM2V3K2xBOFJSTThkdVZ2WnZPcVZtTHNy?=
 =?utf-8?B?UitueDFzZHlHT2V0YmxwZGVTdFVyQlRDQTVlR1Y0V2I0OWlERXl5VXNRK0Y3?=
 =?utf-8?B?djV4ZWNudFE2UlhaU0RnRUZkNERxYmt1Qm5VeWxjMDd1bG1WaVRubjNUcDMx?=
 =?utf-8?B?cVRjbGYzSFAxaEJWS2dXbW14L0VNRFZrSnY2cUU2aFpvSHU1bTdJMDhBZ015?=
 =?utf-8?B?OHJ1Q2pQNnVXbkk4cGtIOUFYYWV4b3hBWUk1ekFwNWt0eUlyald3ZmdYSzg1?=
 =?utf-8?B?N1NlSzJQelRxRVZuc1pHdUV6YjRkUXBETnVjb1k4UTk2TEtnVEhHRWtHbER1?=
 =?utf-8?B?cy9Vcm5PaUpiMnR5YzRGa1ZEanltUElMV0pESkF6N09HdmpkeksxOExPUWZV?=
 =?utf-8?B?MGt0OUg3WFdiUFdIUVVIZ3JUMHMrS0k1SHRBUlVPTWdQV0lRbHkwUUc1Qjcy?=
 =?utf-8?B?bzJEWFZCd2xNeFc0eWlQa05ER09WblZNeWFlblVQRXoybHBmTjBYaFRVdDMr?=
 =?utf-8?B?MjlTTUlPN0loeUhiYUJZQ1h5Y2dOaVh0bW5IbTdXY1NidkxIRVVDMG42Zm9N?=
 =?utf-8?B?SytaTExCYklpVm5jWmY2dFk0Yjh3UEIyUURuakUvRXVraTl0MjZhSDhUMkJP?=
 =?utf-8?B?WmdicDdDRGhwUWIrd1R2V3NTUTZ0RjhVUExHS3JXUTFOb29JR0E3SXBhMGRq?=
 =?utf-8?B?cGQwSXJ4MWtvRkg2bjBWUG04dmhySjZvdXNHQ1QvdklIbzlNVFBCQ0tOYVU3?=
 =?utf-8?B?OUlFRGVmV3B2VndUVDNhQ2VwbGszcDNXZmFXeHZTdjcxaThOcGdiWnpLYzNY?=
 =?utf-8?B?KzVXMVd5ZEZkNGVJR3VRdGo1TEIxQnBhN0NIcjJ2d0NtSFdCaGNGNzltM1lC?=
 =?utf-8?B?TC90VkNKNjArcTdia3pCUkh5SzhmRWZKVzdYOHZ3NVhxZWFlWjV2Zz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 20e85b91-ecca-475f-6371-08df54da81df
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5852.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 03:22:37.0101
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: y0QrmdCz2ZOU0Iuw5fdxQad4AOdQ/2IlxvVeR9njP4avu6lG8IKYB2oggXGe9DeonosSVY7t3oJ9HO92f2Od3A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB507217

--------------Nl30MLcKuKMLD8shXT6Refqt
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/7/26 17:22, Nasrollah Hilmi wrote:
> Hi Mario,
> 
> Thanks for the quick reply and debugging patch! Sorry for the slight
> delay in getting back to you — I got a bit carried away bragging to my
> friends about contributing to upstream Linux :)
> 
>> Can you please open up a kernel bugzilla and attach full acpidump.
> 
> Done — I opened Bugzilla #222400 and attached the full unmodified
> acpidump (TPM enabled, without any local ACPI SSDT override):
> 
>    https://bugzilla.kernel.org/show_bug.cgi?id=222400
> 
> For completeness, the TPM2 table reports start_method = 2
> (ACPI_TPM2_START_METHOD) and AMD fTPM firmware version 3.93.2.5
> (TPM2_PT_FIRMWARE_VERSION_1=0x3005D, TPM2_PT_FIRMWARE_VERSION_2=0x20005).
> 
>> Also; please have a try with this debugging patch.  I'm not sure we
>> really want to do this, but it would be good to confirm your purported
>> root cause.
> 
> I applied your patch on top of vanilla Linux 7.3.8 and booted it with
> NO ACPI SSDT override loaded (`7.3.8-tpmtest`). It cleanly confirms the
> root cause and eliminates the 500 ms/command delay completely, with zero
> errors or warnings from `tpm_crb_acpi`:
> 
>    - tpm_crb_acpi probe:       2018 ms -> ~10 ms (completed at 0.865s)
>    - IMA boot aggregate (11x): 5566 ms -> 12.4 ms (0.9038s -> 0.9162s)
>    - 24x SHA-256 PCR reads (/sys/class/tpm/tpm0/pcr-sha256/*):
>        Before patch:          ~12168 ms (~507 ms/cmd)
>        With ACPI SSDT hack:     45.8 ms (1.91 ms/cmd avg)
>        With your patch:         30.9 ms (1.29 ms/cmd avg, min 0.95 ms,
> max 7.93 ms)
> 
> Userspace boot (`graphical.target`) finished in 2.68 s.
> 
> Tested-by: Nasrollah Hilmi <nasrollah.hilmi@gmail.com>
> 
> Best regards,
> Nasrollah

Thanks for checking.  The root cause seems to jive.  But the one thing 
I'll point out is that on AMD reference system on my side I checked and 
I don't see this same sleep.  This seems to be an HP BIOS bug to me.

Over-generalizing it to all AMD fTPM devices thus seems wrong.  Before 
we go much futher - have you already looked for a BIOS update from HP?

Note: HP might not publish the BIOS update to LVFS for this system, and 
thus you might be forced to apply it another method.

If you're on the latest BIOS and this behavior continues I tend to think 
we would be better off with an dmi_system_id table match somewhere until 
evidence were to show up otherwise.

Attached an updated patch that matches your system.  Please do the 
following:
1) Check for latest BIOS and if you still have the bug.
2) If you confirm you're on the latest version of the BIOS and still 
have the bug test the patch to confirm I got the quirk right.

If we still need the patch LMK and I'll send it next cycle.

> 
> On Mon, Dec 7, 2026 at 10:29 PM Jarkko Sakkinen <jarkko@kernel.org> wrote:
>>
>> On Mon, Dec 07, 2026 at 04:16:08PM -0600, Mario Limonciello wrote:
>>>
>>>
>>> On 12/7/26 16:13, Jarkko Sakkinen wrote:
>>>> On Mon, Dec 07, 2026 at 03:52:06PM -0600, Mario Limonciello wrote:
>>>>>
>>>>>
>>>>> On 12/7/26 15:32, Nasrollah Hilmi wrote:
>>>>>> Hello,
>>>>>>
>>>>>> I am reporting a firmware/driver interaction bug affecting the AMD fTPM
>>>>>> on the HP OMEN Laptop 15-en1xxx (motherboard 88D1, AMI BIOS F.30) across
>>>>>> Linux distributions, where every single TPM 2.0 command incurs an
>>>>>> unconditional ~506-508 ms delay on Linux (adding ~56 seconds to boot and
>>>>>> ~9 seconds to shutdown), while working normally on Windows.
>>>>>>
>>>>>> Hardware / System Info
>>>>>> ----------------------
>>>>>> - System Vendor:  HP
>>>>>> - Product Name:   OMEN Laptop 15-en1xxx
>>>>>> - Product Family: 103C_5335KV HP OMEN
>>>>>> - Product SKU:    3B7M9EA#ABE
>>>>>> - Board Vendor:   HP
>>>>>> - Board Name:     88D1 (version 75.75)
>>>>>> - BIOS Vendor:    AMI
>>>>>> - BIOS Version:   F.30 (10/21/2025)
>>>>>> - CPU:            AMD Ryzen 7 5800H with Radeon Graphics (family 0x19,
>>>>>> model 0x50, stepping 0x0)
>>>>>> - Kernel tested:  7.3.6-11-omarchy (also reproduced across multiple
>>>>>> other Linux distros/kernels)
>>>>>> - ACPI TPM2:      ACPI: TPM2 0x00000000B69D5000 00004C (v04 HPQOEM
>>>>>> 88D1 00000001 HP 00000000)
>>>>>> - ACPI Device:    \_SB_.TPM_ (_HID: MSFT0101, _UID: 1, driver: tpm_crb_acpi)
>>>>>>
>>>>>> Symptoms
>>>>>> --------
>>>>>> With fTPM enabled in BIOS, tpm_crb_acpi probes with no errors or warnings
>>>>>> (only the expected AMD hwrng quirk: `tpm_crb_acpi MSFT0101:00:
>>>>>> Disabling hwrng`).
>>>>>> However, every single TPM2 command (GetCapability, SelfTest, PCR_Read,
>>>>>> PCR_Extend, NV_ReadPublic, FlushContext, etc.) takes ~506-508 ms:
>>>>>>
>>>>>>      - tpm_crb_acpi probe (4 cmds):             2.018 s  (~504 ms/cmd)
>>>>>>      - IMA boot aggregate (11 cmds):            5.566 s  (~506 ms/cmd)
>>>>>>      - systemd-pcrmachine + tpm2-setup-early:  20.213 s
>>>>>>      - systemd-pcrproduct + tpm2-setup:        14.728 s
>>>>>>      - systemd-pcrphase-sysinit (9 cmds):       4.565 s  (~507 ms/cmd)
>>>>>>      - systemd-pcrphase (9 cmds):               4.564 s  (~507 ms/cmd)
>>>>>>      - systemd-pcrlogin@1000 (8 cmds):          4.064 s  (~508 ms/cmd)
>>>>>>      - Shutdown systemd-pcrphase (18 cmds):     9.127 s  (~507 ms/cmd)
>>>>>>
>>>>>> Total boot time exceeds 70 seconds (vs. ~3.6 s userspace boot without
>>>>>> the delay).
>>>>>>
>>>>>> Root Cause (Decompiled DSDT)
>>>>>> ----------------------------
>>>>>> Disassembling the HP DSDT (`HPQOEM 88D1`, rev 2) with `iasl -d` reveals
>>>>>> a firmware bug in `\_SB_.TPM_.STRT`, which is invoked by `\_SB_.TPM_._DSM`
>>>>>> for TCG TPM 2.0 ACPI Start Method UUID `6bbf6cab-5463-4714-b7cd-f0203c0368d4`
>>>>>> (`crb_acpi_start_guid`):
>>>>>>
>>>>>> 1. At root scope (line 143):
>>>>>>           Name (FIRT, One)
>>>>>>
>>>>>> 2. Inside `\_SB_.TPM_.STRT` (lines 5935-5994):
>>>>>>           Method (STRT, 3, Serialized)
>>>>>>           {
>>>>>>               If ((FIRT == One))
>>>>>>               {
>>>>>>                   Sleep (0xFA)
>>>>>>                   Sleep (0xFA)
>>>>>>               }
>>>>>>
>>>>>>               OperationRegion (TPMR, SystemMemory, FTPM, 0x1000)
>>>>>>               Field (TPMR, AnyAcc, NoLock, Preserve)
>>>>>>               {
>>>>>>                   Offset (0x04),
>>>>>>                   FERR,   32,
>>>>>>                   Offset (0x0C),
>>>>>>                   BEGN,   32
>>>>>>               }
>>>>>>
>>>>>>               Name (TIMR, Zero)
>>>>>>               If ((ToInteger (Arg0) != Zero)){}
>>>>>>               Switch (ToInteger (Arg1))
>>>>>>               {
>>>>>>                   Case (Zero)
>>>>>>                   {
>>>>>>                       Return (Buffer (One) { 0x03 })
>>>>>>                   }
>>>>>>                   Case (One)
>>>>>>                   {
>>>>>>                       TIMR = Zero
>>>>>>                       If ((AMDT == One))
>>>>>>                       {
>>>>>>                           While (((BEGN == One) && (TIMR < 0x0200)))
>>>>>>                           {
>>>>>>                               If ((BEGN == One))
>>>>>>                               {
>>>>>>                                   Sleep (One)
>>>>>>                                   TIMR++
>>>>>>                               }
>>>>>>                           }
>>>>>>                       }
>>>>>>                       ...
>>>>>>                       Return (Zero)
>>>>>>                   }
>>>>>>               }
>>>>>>               Return (One)
>>>>>>           }
>>>>>>
>>>>>> 3. Inside `SWAK` and `OWAK` (both called during `_WAK` on S3/S4 resume):
>>>>>>           Method (SWAK, 1, NotSerialized) { FIRT = Zero; ... }
>>>>>>           Method (OWAK, 1, Serialized)    { FIRT = One;  ... }
>>>>>>
>>>>>> Two firmware bugs combine here:
>>>>>> - `STRT` sleeps `2 * 250 ms = 500 ms` whenever `FIRT == One`, and NEVER
>>>>>>      resets `FIRT = Zero`.
>>>>>> - Even after S3/S4 suspend/resume, `_WAK` runs `SWAK` (`FIRT = Zero`)
>>>>>>      followed by `WAK_ -> OWAK` (`FIRT = One`), leaving `FIRT` permanently
>>>>>>      stuck at `One`.
>>>>>>
>>>>>> Because `crb_send()` in `drivers/char/tpm/tpm_crb.c` calls
>>>>>> `crb_do_acpi_start()` on every TPM command when `priv->sm` is
>>>>>> `ACPI_TPM2_COMMAND_BUFFER_WITH_START_METHOD` (8) or
>>>>>> `ACPI_TPM2_START_METHOD` (2),
>>>>>> every TPM2 command hits the unconditional 500 ms sleep (~506-508 ms with
>>>>>> timer slack).
>>>>>>
>>>>>> Note that in the `AMDT == One` path of `STRT`, the ACPI Start method
>>>>>> does not even trigger command execution: `crb_send()` has already
>>>>>> written `CRB_START_INVOKE` (1) to `ctrl_start` (`BEGN`), and `STRT` only
>>>>>> polls `BEGN` waiting for completion—which `tpm_transmit()` already does
>>>>>> via `crb_status()`.
>>>>>>
>>>>>> Verification
>>>>>> ------------
>>>>>> Loading an initrd ACPI SSDT override that clears `\FIRT = Zero` at early
>>>>>> boot (and in `\_SB_.TPM_._PS0` on resume) completely eliminates the
>>>>>> delay:
>>>>>>
>>>>>>      Metric                                    Before     After
>>>>>>      ----------------------------------------  ---------  --------
>>>>>>      tpm_crb_acpi probe                        2018 ms     ~10 ms
>>>>>>      IMA boot aggregate (11 cmds)              5566 ms      17 ms
>>>>>>      systemd-pcrmachine + tpm2-setup-early    20213 ms      83 ms
>>>>>>      systemd-pcrproduct + tpm2-setup          14728 ms      59 ms
>>>>>>      systemd-pcrphase-sysinit                  4565 ms      34 ms
>>>>>>      systemd-pcrlogin@1000                     4064 ms      52 ms
>>>>>>      24x /sys/class/tpm/tpm0/pcr-sha256/*    ~12168 ms     45.8 ms (1.91
>>>>>> ms/cmd avg)
>>>>>>
>>>>>> Userspace boot time dropped from >50 s to 3.61 s with TPM 2.0 active.
>>>>>>
>>>>>> Suggested Kernel Fix
>>>>>> --------------------
>>>>>> An initrd ACPI SSDT works as a local workaround, but is blocked when
>>>>>> UEFI Secure Boot kernel lockdown (`CONFIG_LOCK_DOWN_IN_EFI_SECURE_BOOT`)
>>>>>> is enabled.
>>>>>>
>>>>>> In `drivers/char/tpm/tpm_crb.c`, a DMI quirk (matching `DMI_SYS_VENDOR`
>>>>>> "HP" and `DMI_BOARD_NAME` "88D1", or more generally checking whether
>>>>>> skipping `crb_do_acpi_start()` is appropriate on affected AMD fTPM
>>>>>> platforms reporting `ACPI_TPM2_COMMAND_BUFFER_WITH_START_METHOD`) that
>>>>>> skips calling `crb_do_acpi_start()` in `crb_send()` — while preserving
>>>>>> `tpm_crb_has_idle()` behavior so `crb_cmd_ready`/`crb_go_idle` are not
>>>>>> unexpectedly enabled — would fix this permanently across all Linux
>>>>>> distributions and under Secure Boot lockdown.
>>>>>>
>>>>>> I am happy to provide full `acpidump` / `TPM2` table dumps,
>>>>>> `tpm2_getcap properties-fixed` output, or test any proposed kernel patch
>>>>>> on this hardware.
>>>>>>
>>>>>> Best regards,
>>>>>> Nasrollah Hilmi
>>>>>>
>>>>>> TPM2 ACPI table (hex):
>>>>>>     54 50 4d 32 4c 00 00 00 04 08 48 50 51 4f 45 4d
>>>>>>     38 38 44 31 20 20 20 20 01 00 00 00 48 50 20 20
>>>>>>     00 00 00 00 00 00 00 00 10 05 21 fd 00 00 00 00
>>>>>>     02 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
>>>>>>     00 00 01 00 00 c0 d1 b6 00 00 00 00
>>>>>>
>>>>>> tpm2_getcap properties-fixed:
>>>>>> TPM2_PT_MANUFACTURER:
>>>>>>      raw: 0x414D4400
>>>>>> --
>>>>>> TPM2_PT_VENDOR_STRING_1:
>>>>>>      raw: 0x414D4400
>>>>>> --
>>>>>> TPM2_PT_VENDOR_STRING_2:
>>>>>>      raw: 0x0
>>>>>> --
>>>>>> TPM2_PT_VENDOR_STRING_3:
>>>>>>      raw: 0x0
>>>>>> --
>>>>>> TPM2_PT_VENDOR_STRING_4:
>>>>>>      raw: 0x0
>>>>>> --
>>>>>> TPM2_PT_FIRMWARE_VERSION_1:
>>>>>>      raw: 0x3005D
>>>>>> TPM2_PT_FIRMWARE_VERSION_2:
>>>>>>      raw: 0x20005
>>>>>
>>>>> Can you please open up a kernel bugzilla and attach full acpidump.
>>>>>
>>>>> Also; please have a try with this debugging patch.  I'm not sure we really
>>>>> want to do this, but it would be good to confirm your purported root cause.
>>>>>
>>>>> Thanks,
>>>>
>>>>>   From a974176207c04c060035de1fdc8df34728d705fb Mon Sep 17 00:00:00 2001
>>>>> From: Mario Limonciello <mario.limonciello@amd.com>
>>>>> Date: Mon, 7 Dec 2026 15:49:41 -0600
>>>>> Subject: [PATCH] tpm_crb: Skip the redundant ACPI start method on AMD fTPMs
>>>>>
>>>>> For MSFT0101 devices crb_send() already writes CRB_START_INVOKE to
>>>>> ctrl_start itself, and then additionally evaluates the ACPI start _DSM
>>>>> when the TPM2 table advertises ACPI_TPM2_START_METHOD. On AMD fTPMs the
>>>>> firmware's start method does not trigger anything; it at most polls the
>>>>> same ctrl_start register that tpm_transmit() already polls for
>>>>> completion.
>>>>>
>>>>> Some firmware makes that call expensive. On an HP OMEN 15-en1xxx
>>>>> (board 88D1, BIOS F.30) the method sleeps 2 x 250ms whenever a global
>>>>> flag is set, which is never cleared, so every TPM command takes about
>>>>> 500ms. A boot issues dozens of commands, adding roughly a minute to
>>>>> boot and several seconds to shutdown. Overriding the table with an
>>>>> SSDT is not an option with Secure Boot lockdown.
>>>>>
>>>>> Other AMD firmware confirms the method is not needed: an Insyde-based
>>>>> Ryzen 7640U platform reports start method 2 and its start _DSM merely
>>>>> returns success, while the TPM works with only the direct CRB start.
>>>>>
>>>>> Skip the ACPI start on AMD CPUs for MSFT0101 devices that report
>>>>> ACPI_TPM2_START_METHOD. The decision is made once at probe time and
>>>>> covers both crb_send() and crb_cancel().
>>>>>
>>>>> Reported-by: Nasrollah Hilmi <nasrollah.hilmi@gmail.com>
>>>>> Cc: Jarkko Sakkinen <jarkko@kernel.org>
>>>>> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
>>>>> ---
>>>>>    drivers/char/tpm/tpm_crb.c | 24 ++++++++++++++++++++++++
>>>>>    1 file changed, 24 insertions(+)
>>>>>
>>>>> diff --git a/drivers/char/tpm/tpm_crb.c b/drivers/char/tpm/tpm_crb.c
>>>>> index 46cd753c0cab3..6cb8dea3a2340 100644
>>>>> --- a/drivers/char/tpm/tpm_crb.c
>>>>> +++ b/drivers/char/tpm/tpm_crb.c
>>>>> @@ -104,6 +104,7 @@ struct crb_priv {
>>>>>            u32 __iomem *pluton_reply_addr;
>>>>>            u8 ffa_flags;
>>>>>            u8 ffa_attributes;
>>>>> + bool skip_acpi_start;
>>>>>    };
>>>>>    struct tpm2_crb_smc {
>>>>> @@ -395,11 +396,33 @@ static int crb_recv(struct tpm_chip *chip, u8 *buf, size_t count)
>>>>>            return expected;
>>>>>    }
>>>>> +/*
>>>>> + * On AMD fTPMs (MSFT0101) the CRB start register is always written directly
>>>>> + * by crb_send(), and the firmware's ACPI start method only polls that same
>>>>> + * register for completion, which tpm_transmit() does anyway. Some firmware
>>>>> + * additionally sleeps unconditionally in the method, costing ~500ms per
>>>>> + * command. Don't call it there.
>>>>> + */
>>>>
>>>> Could be shorter. E.g., even if the last sentence did not exist, we
>>>> still would get this. Trim this paragraph a bit overall, if by any means
>>>> possible.
>>>>
>>>>> +static bool crb_skip_acpi_start(struct crb_priv *priv)
>>>>> +{
>>>>> +#ifdef CONFIG_X86
>>>>> + return boot_cpu_data.x86_vendor == X86_VENDOR_AMD &&
>>>>> +        !strcmp(priv->hid, "MSFT0101") &&
>>>>> +        priv->sm == ACPI_TPM2_START_METHOD;
>>>>> +#else
>>>>> + return false;
>>>>> +#endif
>>>>> +}
>>>>> +
>>>>>    static int crb_do_acpi_start(struct tpm_chip *chip)
>>>>>    {
>>>>> + struct crb_priv *priv = dev_get_drvdata(&chip->dev);
>>>>>            union acpi_object *obj;
>>>>>            int rc;
>>>>> + if (priv->skip_acpi_start)
>>>>> +         return 0;
>>>>> +
>>>>>            obj = acpi_evaluate_dsm(chip->acpi_dev_handle,
>>>>>                                    &crb_acpi_start_guid,
>>>>>                                    CRB_ACPI_START_REVISION_ID,
>>>>> @@ -872,6 +895,7 @@ static int crb_acpi_probe(struct platform_device *pdev)
>>>>>            priv->sm = sm;
>>>>>            priv->hid = acpi_device_hid(device);
>>>>> + priv->skip_acpi_start = crb_skip_acpi_start(priv);
>>>>>            rc = crb_map_io(dev, priv, buf);
>>>>>            if (rc)
>>>>> --
>>>>> 2.43.0
>>>>>
>>>>
>>>> With a quick skim looks ok'ish. Just pre-approving in the sense that if
>>>> this turns out to be a resolving fix, then sending this won't completely
>>>> overturn the implementation.
>>>>
>>>
>>> Thanks, yeah I didn't want to fight with the LLM too much on commentary
>>> detail while we're in a debugging phase.  The commit text is also quite
>>> heavy.
>>>
>>> If we do go forward with this approach I'll trim it all up.
>>
>> Yeah that type of negation made me figure out the source. That's why I
>> thought it is better to give "this is ok" stamp ;-)
>>
>> Everytime I've ended up using similar negation just by coincident, the
>> "fooler's syndrome" haunts me the whole day. This year feels living
>> in some kind of Claude haiku dystopia...
>>
>> Br, Jarkko

--------------Nl30MLcKuKMLD8shXT6Refqt
Content-Type: text/x-patch; charset=UTF-8;
 name="0001-tpm_crb-Skip-the-ACPI-start-method-on-HP-OMEN-15-en1.patch"
Content-Disposition: attachment;
 filename*0="0001-tpm_crb-Skip-the-ACPI-start-method-on-HP-OMEN-15-en1.pa";
 filename*1="tch"
Content-Transfer-Encoding: base64

RnJvbSAxNWFlOGMwNDM5MGU0NDM4NWJhZTliZDg1OTIyNmIwMTM0MmRkN2FkIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBNYXJpbyBMaW1vbmNpZWxsbyA8bWFyaW8ubGltb25jaWVsbG9A
YW1kLmNvbT4KRGF0ZTogTW9uLCA3IERlYyAyMDI2IDE1OjQ5OjQxIC0wNjAwClN1YmplY3Q6IFtQ
QVRDSF0gdHBtX2NyYjogU2tpcCB0aGUgQUNQSSBzdGFydCBtZXRob2Qgb24gSFAgT01FTiAxNS1l
bjF4eHgKCkV2ZXJ5IFRQTSBjb21tYW5kIG9uIHRoZSBIUCBPTUVOIDE1LWVuMXh4eCAoYm9hcmQg
ODhEMSkgdGFrZXMgYWJvdXQKNTA3IG1zLCB3aGljaCBhZGRzIGFib3V0IGEgbWludXRlIHRvIGJv
b3QuIFRoZSBmaXJtd2FyZSdzIHN0YXJ0IG1ldGhvZCwKX1NCLlRQTS5TVFJULCBzbGVlcHMgMiB4
IDI1MCBtcyB3aGVuZXZlciBGSVJUIGlzIE9uZS4gRklSVCBpcyBPbmUgYXQKYm9vdCwgU1RSVCBu
ZXZlciBjbGVhcnMgaXQsIGFuZCBfV0FLIHNldHMgaXQgYWdhaW4gb24gcmVzdW1lLgoKY3JiX3Nl
bmQoKSBoYXMgYWxyZWFkeSB3cml0dGVuIENSQl9TVEFSVF9JTlZPS0UgZm9yIE1TRlQwMTAxLCBh
bmQgd2l0aApBTURUIHNldCwgYXMgaXQgaXMgaGVyZSwgdGhlIHJlc3Qgb2YgU1RSVCBvbmx5IHBv
bGxzIHRoYXQgcmVnaXN0ZXIsCndoaWNoIHRwbV90cmFuc21pdCgpIGRvZXMgYW55d2F5LiBTa2lw
IHRoZSBtZXRob2Qgb24gdGhpcyBib2FyZCBpbiBib3RoCmNyYl9zZW5kKCkgYW5kIGNyYl9jYW5j
ZWwoKS4gT3RoZXIgYm9hcmRzIGtlZXAgY2FsbGluZyBpdCwgc2luY2UgU1RSVAp3cml0ZXMgdG8g
dGhlIGNvbnRyb2xsZXIgd2hlbiBBTURUIGlzIGNsZWFyLgoKUmVhZGluZyB0aGUgMjQgU0hBLTI1
NiBQQ1JzIGZyb20gc3lzZnMgb24gYSBSeXplbiA3IDU4MDBIIGRyb3BzIGZyb20KYWJvdXQgMTIu
MiBzIHRvIDMxIG1zLgoKUmVwb3J0ZWQtYnk6IE5hc3JvbGxhaCBIaWxtaSA8bmFzcm9sbGFoLmhp
bG1pQGdtYWlsLmNvbT4KQ2xvc2VzOiBodHRwczovL2J1Z3ppbGxhLmtlcm5lbC5vcmcvc2hvd19i
dWcuY2dpP2lkPTIyMjQwMApUZXN0ZWQtYnk6IE5hc3JvbGxhaCBIaWxtaSA8bmFzcm9sbGFoLmhp
bG1pQGdtYWlsLmNvbT4KQ2M6IEphcmtrbyBTYWtraW5lbiA8amFya2tvQGtlcm5lbC5vcmc+ClNp
Z25lZC1vZmYtYnk6IE1hcmlvIExpbW9uY2llbGxvIDxtYXJpby5saW1vbmNpZWxsb0BhbWQuY29t
PgotLS0KIGRyaXZlcnMvY2hhci90cG0vdHBtX2NyYi5jIHwgMzAgKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgMzAgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdp
dCBhL2RyaXZlcnMvY2hhci90cG0vdHBtX2NyYi5jIGIvZHJpdmVycy9jaGFyL3RwbS90cG1fY3Ji
LmMKaW5kZXggNDZjZDc1M2MwY2FiMy4uYTdjODU2MjQxZTc5MyAxMDA2NDQKLS0tIGEvZHJpdmVy
cy9jaGFyL3RwbS90cG1fY3JiLmMKKysrIGIvZHJpdmVycy9jaGFyL3RwbS90cG1fY3JiLmMKQEAg
LTEyLDYgKzEyLDcgQEAKICAqLwogCiAjaW5jbHVkZSA8bGludXgvYWNwaS5oPgorI2luY2x1ZGUg
PGxpbnV4L2RtaS5oPgogI2luY2x1ZGUgPGxpbnV4L2hpZ2htZW0uaD4KICNpbmNsdWRlIDxsaW51
eC9yY3VsaXN0Lmg+CiAjaW5jbHVkZSA8bGludXgvbW9kdWxlLmg+CkBAIC0xMDQsNiArMTA1LDcg
QEAgc3RydWN0IGNyYl9wcml2IHsKIAl1MzIgX19pb21lbSAqcGx1dG9uX3JlcGx5X2FkZHI7CiAJ
dTggZmZhX2ZsYWdzOwogCXU4IGZmYV9hdHRyaWJ1dGVzOworCWJvb2wgc2tpcF9hY3BpX3N0YXJ0
OwogfTsKIAogc3RydWN0IHRwbTJfY3JiX3NtYyB7CkBAIC0zOTUsMTEgKzM5NywzOCBAQCBzdGF0
aWMgaW50IGNyYl9yZWN2KHN0cnVjdCB0cG1fY2hpcCAqY2hpcCwgdTggKmJ1Ziwgc2l6ZV90IGNv
dW50KQogCXJldHVybiBleHBlY3RlZDsKIH0KIAorLyoKKyAqIFRoZSBBQ1BJIHN0YXJ0IG1ldGhv
ZCBvbiB0aGVzZSBib2FyZHMgb25seSBzbGVlcHMgYW5kIHRoZW4gd2FpdHMgZm9yIHRoZQorICog
Q1JCIHN0YXJ0IHJlZ2lzdGVyIHRoYXQgdHBtX3RyYW5zbWl0KCkgcG9sbHMgYW55d2F5LiBjcmJf
c2VuZCgpIGhhcworICogYWxyZWFkeSB3cml0dGVuIENSQl9TVEFSVF9JTlZPS0UgZm9yIE1TRlQw
MTAxLgorICovCitzdGF0aWMgY29uc3Qgc3RydWN0IGRtaV9zeXN0ZW1faWQgY3JiX3NraXBfYWNw
aV9zdGFydF90YWJsZVtdID0geworCXsKKwkJLyogSFAgT01FTiAxNS1lbjF4eHggKi8KKwkJLm1h
dGNoZXMgPSB7CisJCQlETUlfTUFUQ0goRE1JX0JPQVJEX1ZFTkRPUiwgIkhQIiksCisJCQlETUlf
TUFUQ0goRE1JX0JPQVJEX05BTUUsICI4OEQxIiksCisJCX0sCisJfSwKKwl7IH0KK307CisKK3N0
YXRpYyBib29sIGNyYl9za2lwX2FjcGlfc3RhcnQoc3RydWN0IGNyYl9wcml2ICpwcml2KQorewor
CXJldHVybiBwcml2LT5zbSA9PSBBQ1BJX1RQTTJfU1RBUlRfTUVUSE9EICYmCisJICAgICAgICFz
dHJjbXAocHJpdi0+aGlkLCAiTVNGVDAxMDEiKSAmJgorCSAgICAgICBkbWlfY2hlY2tfc3lzdGVt
KGNyYl9za2lwX2FjcGlfc3RhcnRfdGFibGUpOworfQorCiBzdGF0aWMgaW50IGNyYl9kb19hY3Bp
X3N0YXJ0KHN0cnVjdCB0cG1fY2hpcCAqY2hpcCkKIHsKKwlzdHJ1Y3QgY3JiX3ByaXYgKnByaXYg
PSBkZXZfZ2V0X2RydmRhdGEoJmNoaXAtPmRldik7CiAJdW5pb24gYWNwaV9vYmplY3QgKm9iajsK
IAlpbnQgcmM7CiAKKwlpZiAocHJpdi0+c2tpcF9hY3BpX3N0YXJ0KQorCQlyZXR1cm4gMDsKKwog
CW9iaiA9IGFjcGlfZXZhbHVhdGVfZHNtKGNoaXAtPmFjcGlfZGV2X2hhbmRsZSwKIAkJCQkmY3Ji
X2FjcGlfc3RhcnRfZ3VpZCwKIAkJCQlDUkJfQUNQSV9TVEFSVF9SRVZJU0lPTl9JRCwKQEAgLTg3
Miw2ICs5MDEsNyBAQCBzdGF0aWMgaW50IGNyYl9hY3BpX3Byb2JlKHN0cnVjdCBwbGF0Zm9ybV9k
ZXZpY2UgKnBkZXYpCiAKIAlwcml2LT5zbSA9IHNtOwogCXByaXYtPmhpZCA9IGFjcGlfZGV2aWNl
X2hpZChkZXZpY2UpOworCXByaXYtPnNraXBfYWNwaV9zdGFydCA9IGNyYl9za2lwX2FjcGlfc3Rh
cnQocHJpdik7CiAKIAlyYyA9IGNyYl9tYXBfaW8oZGV2LCBwcml2LCBidWYpOwogCWlmIChyYykK
LS0gCjIuNDMuMAoK

--------------Nl30MLcKuKMLD8shXT6Refqt--
